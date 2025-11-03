# Gunakan base image Node.js
FROM node:18-alpine

# Set working directory
WORKDIR /app

# Copy package dan source code
COPY package*.json ./
RUN npm install

COPY . .

# Jalankan aplikasi
EXPOSE 3000
CMD ["npm", "start"]
