From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pax-utils: Fix build on non-Linux by disabling libcap
Date: Thu, 07 Sep 2023 06:57:03 +0000
Message-ID: <245135.c1709580775@nixpkgs.nixlore.dev>
In-Reply-To: <245135@nixpkgs.nixlore.dev>
References: <245135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245135#issuecomment-1709580775
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[25/27] Linking target dumpelf.fuzz
FAILED: dumpelf.fuzz 
clang  -o dumpelf.fuzz dumpelf.fuzz.p/paxinc.c.o dumpelf.fuzz.p/security.c.o dumpelf.fuzz.p/xfuncs.c.o dumpelf.fuzz.p/paxelf.c.o dumpelf.fuzz.p/paxldso.c.o dumpelf.fuzz.p/dumpelf.c.o -Wl,-dead_strip_dylibs -Wl,-headerpad_max_install_names -Wl,-undefined,error -g3 -ggdb -fsanitize=fuzzer -fsanitize-coverage=edge -DPAX_UTILS_LIBFUZZ=1
ld: file not found: /nix/store/l3lkdfm7sg1wwc850451cikqds766h15-clang-wrapper-11.1.0/resource-root/lib/darwin/libclang_rt.ubsan_osx_dynamic.dylib
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
[26/27] Compiling C object scanelf.p/scanelf.c.o
ninja: build stopped: subcommand failed.
```
