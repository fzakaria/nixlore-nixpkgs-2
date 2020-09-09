From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: 2.65c -> 2.66c
Date: Wed, 09 Sep 2020 21:20:26 +0000
Message-ID: <94680.c689828248@nixpkgs.nixlore.dev>
In-Reply-To: <94680@nixpkgs.nixlore.dev>
References: <94680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94680#issuecomment-689828248
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmmmmm... tests are failing for me on i686:

```
[*] Testing the CC wrapper and instrumentation output...
unset AFL_USE_ASAN AFL_USE_MSAN AFL_INST_RATIO; AFL_QUIET=1 AFL_PATH=. AFL_LLVM_LAF_SPLIT_SWITCHES=1 AFL_LLVM_LAF_TRANSFORM_COMPARES=1 AFL_LLVM_LAF_SPLIT_COMPARES=1 ../afl-clang-fast -O3 -funroll-loops -fPIC -D_FORTIFY_SOURCE=2 -Wall -g -Wno-pointer-sign -I ../include/ -DAFL_PATH=\"/nix/store/gi82s5h35sly0y0am2c9w5c5ng40yghx-aflplusplus-2.66c/lib/afl\" -DBIN_PATH=\"/nix/store/gi82s5h35sly0y0am2c9w5c5ng40yghx-aflplusplus-2.66c/bin\" -DLLVM_BINDIR=\"/nix/store/p347p4hhighw33zx8bhmvybwl2af0c39-llvm-9.0.1/bin\" -DVERSION=\"++2.66c\" -DLLVM_LIBDIR=\"/nix/store/l30kxpx9b5176mmj5nly8lzzzk1zralb-llvm-9.0.1-lib/lib\" -DLLVM_VERSION=\"9.0.1\" -DAFL_CLANG_FLTO=\"-flto=full\" -DAFL_REAL_LD=\"\" -DAFL_CLANG_FUSELD=\"1\" -DCLANG_BIN=\"clang\" -DCLANGPP_BIN=\"clang++\" -DUSE_BINDIR=0 -Wno-unused-function ../test-instr.c -o test-instr
/nix/store/j7la2zygdbwg2yz7x20g28gyp9apni42-binutils-2.31.1/bin/ld: cannot find /nix/store/n6455n8zivqs6gfydxif4qi83smslqwi-clang-wrapper-9.0.1/resource-root/lib/linux/libclang_rt.ubsan_standalone-i386.a: No such file or directory
clang-9: error: linker command failed with exit code 1 (use -v to see invocation)
```

The i686 package is available under `pkgsi686Linux.aflplusplus` if you want to see for yourself.
