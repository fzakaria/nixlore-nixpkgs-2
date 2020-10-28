From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Doc: Missing information on NS-3
Date: Wed, 28 Oct 2020 11:40:15 +0000
Message-ID: <101920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101920
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Basically it would be nice, if there was some more documentation for how to use NS-3, to make various simulations.

At the moment I have gotten it to work, using the following Makefile, shell.nix and hello-simulator.cc (https://www.nsnam.org/doxygen/hello-simulator_8cc_source.html)

shell.nix
```
with import <nixpkgs> {};

mkShell {
  buildInputs = with pkgs; [
    ns-3
    clang
    pkg-config
  ];
}
```
Makefile
```
# the compiler: gcc for C program, define as g++ for C++
CC = clang++

DEBUG=-DNS3_LOG_ENABLE

LIBS = libns3-dev-core-debug

# compiler flags:
#  -g    adds debugging information to the executable file
#  -Wall turns on most, but not all, compiler warnings
CFLAGS  = -g -Wall -Wextra $(shell pkg-config --cflags $(LIBS))
LDFLAGS=$(shell pkg-config --libs $(LIBS))

# the build target executable:
TARGET = hello-simulator

all: $(TARGET)

$(TARGET): $(TARGET).cc
	$(CC) $(DEBUG) $(CFLAGS) $(LDFLAGS) -o $(TARGET) $(TARGET).cc

clean:
	$(RM) $(TARGET)
```
Does it make sense to make a short doc about this @teto  ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101920
