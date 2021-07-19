From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 2.0.1 > 2.0.25.
Date: Mon, 19 Jul 2021 20:49:11 +0000
Message-ID: <130659.c882849376@nixpkgs.nixlore.dev>
In-Reply-To: <130659@nixpkgs.nixlore.dev>
References: <130659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130659#issuecomment-882849376
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically, it fails like this:
```
hared:INFO: (Emscripten: Running sanity checks)
cache:INFO: generating system headers: sysroot_install.stamp... (this will be cached in "/nix/store/p7rmq1j3nrvhk31hx9iknmvm2mc5rp4c-emscripten-2.0.25/share/emscripten/cache/sysroot_install.stamp" for subsequent builds)
cache:INFO:  - ok
cache:INFO: generating system asset: sysroot/lib/wasm32-emscripten/lto/crt1.o... (this will be cached in "/nix/store/p7rmq1j3nrvhk31hx9iknmvm2mc5rp4c-emscripten-2.0.25/share/emscripten/cache/sysroot/lib/wasm32-emscripten/lto/crt1.o" for subsequent builds)
In file included from /nix/store/p7rmq1j3nrvhk31hx9iknmvm2mc5rp4c-emscripten-2.0.25/share/emscripten/system/lib/libc/crt1.c:12:
/nix/store/p7rmq1j3nrvhk31hx9iknmvm2mc5rp4c-emscripten-2.0.25/share/emscripten/cache/sysroot/include/compat/stdlib.h:14:15: fatal error: 'stdlib.h' file not found
#include_next <stdlib.h>
              ^~~~~~~~~~
1 error generated.
emcc: error: '/nix/store/z4cg3qr4dcaqaw6wnvhfpyg6qykh8yy3-emscripten-llvm-2.0.25/bin/clang -target wasm32-unknown-emscripten -DEMSCRIPTEN -fignore-exceptions -mllvm -combiner-global-alias-analysis=false -mllvm -enable-emscripten-sjlj -mllvm -disable-lsr -D__EMSCRIPTEN_major__=2 -D__EMSCRIPTEN_minor__=0 -D__EMSCRIPTEN_tiny__=25 -D_LIBCPP_ABI_VERSION=2 -Dunix -D__unix -D__unix__ -Werror=implicit-function-declaration -Xclang -iwithsysroot/include/SDL --sysroot=/nix/store/p7rmq1j3nrvhk31hx9iknmvm2mc5rp4c-emscripten-2.0.25/share/emscripten/cache/sysroot -Xclang -iwithsysroot/include/compat -Werror -fno-unroll-loops -D_XOPEN_SOURCE=700 -Wno-unused-result -O2 -g -I/nix/store/p7rmq1j3nrvhk31hx9iknmvm2mc5rp4c-emscripten-2.0.25/share/emscripten/system/lib/libc/musl/src/internal -c /nix/store/p7rmq1j3nrvhk31hx9iknmvm2mc5rp4c-emscripten-2.0.25/share/emscripten/system/lib/libc/crt1.c -o /nix/store/p7rmq1j3nrvhk31hx9iknmvm2mc5rp4c-emscripten-2.0.25/share/emscripten/cache/build/crt1/crt1.o' failed (returned 1)
```
It works if `-iwithsysroot/include` is added to that `clang` command line, and I don't understand why that isn't done implicitly.  I also don't understand why this would be Nix specific.
