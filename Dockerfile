# 1. 使用最适合 Go 1.22 技术栈的轻量级官方 Alpine 镜像
FROM golang:1.22-alpine

# 安装必要的系统工具（如 git 以支持 Git 历史）
RUN apk add --no-cache git ca-certificates build-base

# 2. 全局设定工作目录为 /app
WORKDIR /app

# 3. 将当前目录下的所有文件（包含隐藏的 .git 文件夹）拷贝到容器的 /app 目录中
COPY . .

# 4. 安装/下载 Go 项目依赖包，并清理缓存
RUN go mod download && go mod verify

# 编译 Go 应用，生成名为 core_server 的二进制文件
RUN go build -o core_server .

# 6. 暴露该服务监听的 8080 端口
EXPOSE 8080

# 7. 默认启动命令：运行核心服务
CMD ["./core_server", "run", "."]
