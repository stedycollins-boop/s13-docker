FROM node:22-alpine

LABEL org.opencontainers.image.title="S13 Training Camps"

WORKDIR /app

COPY app/server.js ./server.js
COPY web/public ./public

RUN mkdir -p /data && chown node:node /data

USER node

EXPOSE 8080

CMD ["node", "server.js"]
