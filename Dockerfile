FROM node:20-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev
COPY app.js ./
COPY controllers ./controllers
COPY db ./db
COPY models ./models
COPY routes ./routes
EXPOSE 3000
CMD ["node", "app.js"]
