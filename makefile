APP := ./cmd/app
BIN := ./tmp/main
WGO_VER := @latest

build:
	mkdir -p $(dir $(BIN))
	go build -o $(BIN) $(APP)

run: build
	$(BIN)

build-run: run

watch:
	@if command -v wgo > /dev/null; then \
			echo "Watching..."; \
			wgo -file .go clear :: wgo run ./cmd/app/main.go; \
		else \
			read -p "'wgo' is not installed. Do you want to install it? [Y/n] " choice; \
			if [ "$$choice" != "n" ] && [ "$$choice" != "N" ]; then \
				go install github.com/bokwoon95/wgo$(WGO_VER); \
				wgo -file .go clear :: wgo run ./cmd/app/main.go; \
			else \
				echo "You chose not to install wgo. Exiting..."; \
				exit 1; \
			fi; \
    	fi

test:
	go test ./...

lint:
	@if command -v golangci-lint > /dev/null; then \
		golangci-lint run ./...; \
	else \
		read -p "'golangci-lint' is not installed. Do you want to install it? [Y/n] " choice; \
		if [ "$$choice" != "n" ] && [ "$$choice" != "N" ]; then \
			go install github.com/golangci/golangci-lint/cmd/golangci-lint@latest; \
			golangci-lint run ./...; \
		else \
			echo "You chose not to install golangci-lint. Exiting..."; \
			exit 1; \
		fi; \
	fi

.PHONY: build run build-run watch test lint