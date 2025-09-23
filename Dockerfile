# Etapa 1: Build de Angular
FROM node:22 AS build
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build --prod

# Etapa 2: Servir con Nginx
FROM nginx:alpine
COPY --from=build /app/dist/proyecto2/browser /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf
