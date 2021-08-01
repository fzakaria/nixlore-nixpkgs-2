From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-grpc-web: init at 1.2.1
Date: Sun, 01 Aug 2021 07:38:56 +0000
Message-ID: <132095.c890468659@nixpkgs.nixlore.dev>
In-Reply-To: <132095@nixpkgs.nixlore.dev>
References: <132095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132095#issuecomment-890468659
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When cross-compiling (building `pkgsCross.aarch64-multiplatform.protoc-gen-grpc-web`), I got this error:
```
aarch64-unknown-linux-gnu-g++ -std=c++11 -I/usr/local/include -pthread  -c -o grpc_generator.o grpc_generator.cc
grpc_generator.cc:19:10: fatal error: google/protobuf/compiler/code_generator.h: No such file or directory
   19 | #include <google/protobuf/compiler/code_generator.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [<builtin>: grpc_generator.o] Error 1
```
So protobuf needs to be a (non-native) build input.  You might want to set `strictDeps = true;` to help catch this sort of issue when not cross-compiling.
