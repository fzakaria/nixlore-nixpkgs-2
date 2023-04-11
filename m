From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Tue, 11 Apr 2023 07:15:22 +0000
Message-ID: <209870.c1502797805@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1502797805
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another regression: `llvmPackages_13.compiler-rt-libc`. #225220 does not fix it.

This failure happens due to unexpected effect of `-isystem` parametrs between `cc-wrapper` and `compiler-rt`:
```
$ /nix/store/9jd7334lgba7ailm0lp7v6a9wfdxzfiv-gcc-wrapper-12.2.0/bin/g++  -I/home/slyfox/ns/source/compiler-rt/lib/fuzzer/../../include -Wall -std=c++14 -Wno-unused-parameter -O3 -DNDEBUG  -I/nix/store/xpb6n3m25j9z3m337lb6xvps49f9h197-libxcrypt-4.4.33/include -fPIC -fno-builtin -fno-exceptions -fomit-frame-pointer -funwind-tables -fno-stack-protector -fvisibility=hidden -fno-lto -O3 -g -Wno-variadic-macros -D_LIBCPP_ABI_VERSION=Fuzzer -nostdinc++ -fno-omit-frame-pointer -isystem /home/slyfox/ns/source/compiler-rt/build/lib/fuzzer/libcxx_fuzzer_x86_64/include/c++/v1 -MD -MT lib/fuzzer/CMakeFiles/RTfuzzer_interceptors.x86_64.dir/FuzzerInterceptors.cpp.o -MF CMakeFiles/RTfuzzer_interceptors.x86_64.dir/FuzzerInterceptors.cpp.o.d -o CMakeFiles/RTfuzzer_interceptors.x86_64.dir/FuzzerInterceptors.cpp.o -c /home/slyfox/ns/source/compiler-rt/lib/fuzzer/FuzzerInterceptors.cpp
In file included from /home/slyfox/ns/source/compiler-rt/lib/fuzzer/FuzzerInterceptors.cpp:28:
/home/slyfox/ns/source/compiler-rt/build/lib/fuzzer/libcxx_fuzzer_x86_64/include/c++/v1/cstddef:44:15: fatal error: stddef.h: No such file or directory
   44 | #include_next <stddef.h>
      |               ^~~~~~~~~~

# Adding -v:
 /home/slyfox/ns/source/compiler-rt/lib/fuzzer/../../include
 /nix/store/xpb6n3m25j9z3m337lb6xvps49f9h197-libxcrypt-4.4.33/include
 /nix/store/f6a6z5yq0wshkr731f0k3ihprr062db2-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/include
 /nix/store/f6a6z5yq0wshkr731f0k3ihprr062db2-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/include-fixed
 /home/slyfox/ns/source/compiler-rt/build/lib/fuzzer/libcxx_fuzzer_x86_64/include/c++/v1
 /nix/store/3spli4b325rsxnbv8hjhbjpy1mr15fa3-python3-3.10.11/include
 /nix/store/8vbd7jw624jv7c2nzyd9vbrivq1lvdr0-llvm-13.0.1-dev/include
 /nix/store/khcdzvy4y7kf229dzad56azfbf3n1sx8-ncurses-6.4-dev/include
 /nix/store/99gmdzb42igk1iqcp28ijy5k9wwxsmpr-zlib-1.2.13-dev/include
 /nix/store/f6a6z5yq0wshkr731f0k3ihprr062db2-gcc-12.2.0/include
 /nix/store/7wgdxdmrwia6g6x9d8hdviljkl4qs2ix-glibc-2.37-8-dev/include
```
Here `gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/include` (which contains `<stddef.h>`) comes before `compiler-rt/build/lib/fuzzer/libcxx_fuzzer_x86_64/include/c++/v1` (which defines `<cstddef>` and relies on `<stddef.h>` presence down the include chain). Ideally it should be the other way around.
