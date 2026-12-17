FROM node:18.16.0-alpine3.18 as builder
WORKDIR /app
COPY ./package*.json ./
RUN npm run install
COPY . .
RUN npm run build


FROM nginx:1.25.2-alpine
WORKDIR /usr/share/nginx/html
COPY --from=builder /app/dist /usr/share/nginx/html/
