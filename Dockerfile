# FROM node:lts-bullseye-slim
# Node 26.15.1, pinned by version and by the digest of the multi-platform
# index: Node 16 is no longer maintained, and a moving tag would hide the
# version in service. Change the version, the digest and .nvmrc together.
FROM node:26.15.1-alpine@sha256:5f34ae846dc28d3666d2929d94301a3cf79ca946c36f467525ee869dfb171e33
  
# Create app directory
WORKDIR /usr/src/app

# Install app dependencies
# A wildcard is used to ensure both package.json AND package-lock.json are copied
# where available (npm@5+)
COPY package*.json ./

# Installs exactly the versions of package-lock.json; no package needs
# its install scripts.
RUN npm ci --ignore-scripts
# If you are building your code for production
# RUN npm ci --only=production

# Bundle app source
COPY . .

# Express answers an error (a malformed JSON body, for example) without its
# message and stack only in production; the environment file of the server
# does not set NODE_ENV. After npm ci, which it does not change here.
ENV NODE_ENV=production

# The service writes nothing on the disk: it runs as the unprivileged user
# of the image, and the code stays owned by root, read only for it.
USER node

EXPOSE 8080
CMD [ "node", "index.js" ]
