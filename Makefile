CC := clang
CFLAGS := -g -Wall -Werror -Wno-unused-function -Wno-unused-variable

SYS_LIBS := -lpthread -lcrypto -lm

all: client_test

clean:
	rm -f file_test message_test

# Main application (optional future target)
# No main application for now.
#
file_test: ./tests/file_test.c ./src/file.c ./src/htable.c
	$(CC) $(CFLAGS) -Wno-deprecated-declarations \
	-o file_test \
	./tests/file_test.c ./src/file.c ./src/htable.c \
	$(SYS_LIBS)

message_test: ./tests/message_test.c ./src/message.c
	$(CC) $(CFLAGS) -o message_test \
	./tests/message_test.c ./src/message.c

zip:
	@echo "Generating tiny-torrent.zip file..."
	@zip -q -r tiny-torrent.zip . \
	-x .git/\* .vscode/\* .clang-format .gitignore tiny-torrent
	@echo "Done."
