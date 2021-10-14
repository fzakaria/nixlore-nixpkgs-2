From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: drop 0.36.1
Date: Thu, 14 Oct 2021 17:13:36 +0000
Message-ID: <141646.c943556955@nixpkgs.nixlore.dev>
In-Reply-To: <141646@nixpkgs.nixlore.dev>
References: <141646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141646#issuecomment-943556955
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/1i41fmdm9bwh5yqv2jdjkfs131072pn2-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j24 -l24 SHELL=/nix/store/wadmyilr414n7bimxysbny876i2vlm5r-bash-5.1-p8/bin/bash CRYSTAL_CONFIG_VERSION=1.0.0 all docs
[33mUsing /nix/store/4f8rd10yc4hgzpjzndp9pw7ikaaj0ijq-llvm-11.1.0-dev/bin/llvm-config [version=11.1.0][0m
g++ -c  -o src/llvm/ext/llvm_ext.o src/llvm/ext/llvm_ext.cc -I/nix/store/4f8rd10yc4hgzpjzndp9pw7ikaaj0ijq-llvm-11.1.0-dev/include -std=c++14   -fno-exceptions -D_GNU_SOURCE -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS
gcc -fPIC    -c -o src/ext/sigfault.o src/ext/sigfault.c
ar -rcs src/ext/libcrystal.a src/ext/sigfault.o
CRYSTAL_CONFIG_LIBRARY_PATH="/nix/store/212pjbi2z2ph51q3xfrhdkiih61rdijs-crystal-1.0.0-lib/crystal:/nix/store/j3rnj15il55mhkaq9ba1807v90hlczv5-crystal-binary-1.0.0/bin/../lib/crystal/lib" CRYSTAL_CONFIG_BUILD_COMMIT="" SOURCE_DATE_EPOCH="1634230406" ./bin/crystal build --release --single-module --threads 24  -o .build/crystal src/compiler/crystal.cr -D without_openssl -D without_zlib
./bin/crystal docs src/docs_main.cr  --project-name=Crystal --project-version=1.0.0 --source-refname=
[33mUsing compiled compiler at .build/crystal[0m
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
check flags: -j24 -l24 SHELL=/nix/store/wadmyilr414n7bimxysbny876i2vlm5r-bash-5.1-p8/bin/bash CRYSTAL_CONFIG_VERSION=1.0.0 VERBOSE=y compiler_spec
[33mUsing /nix/store/4f8rd10yc4hgzpjzndp9pw7ikaaj0ijq-llvm-11.1.0-dev/bin/llvm-config [version=11.1.0][0m
CRYSTAL_CONFIG_LIBRARY_PATH="/nix/store/212pjbi2z2ph51q3xfrhdkiih61rdijs-crystal-1.0.0-lib/crystal" CRYSTAL_CONFIG_BUILD_COMMIT="" SOURCE_DATE_EPOCH="1634230406" ./bin/crystal build --release --single-module --threads 24  --exclude-warnings spec/std --exclude-warnings spec/compiler -o .build/compiler_spec spec/compiler_spec.cr
[33mUsing compiled compiler at .build/crystal[0m
[33mUsing compiled compiler at .build/crystal[0m
.build/compiler_spec 
[32m.[0mInvalid memory access (signal 11) at address 0x410e79c2
[0x1085b16] ???
[0xcebab2] __crystal_sigfault_handler +514
[0x7ffff1b30ef0] ???
[0x81e159] ???
[0x80f3bd] ???
[0x7edd2a] ???
[0x83d930] ???
[0x7ede83] ???
[0x7f9228] ???
[0x7ed392] ???
[0x7f9228] ???
[0x7ed392] ???
[0x83d930] ???
[0x7ede83] ???
[0x7ef043] ???
[0x83d930] ???
[0x7ede83] ???
[0x7ef043] ???
[0x83d930] ???
[0x7ede83] ???
[0x7ef043] ???
[0x84d048] ???
[0x7edb4d] ???
[0x83d930] ???
[0x7ede83] ???
[0x7ef043] ???
[0x83d930] ???
[0x7ede83] ???
[0x7ef043] ???
[0x83d930] ???
[0x7ede83] ???
[0x7ef043] ???
[0x83d930] ???
[0x7ede83] ???
[0x7e9fae] ???
[0x7e716b] ???
[0xd1cfd1] ???
[0xd0f211] ???
[0xd0eca4] ???
[0xd0a86c] ???
[0xd08f63] ???
[0xd0bcc5] ???
[0xd0bb33] ???
[0xcff695] ???
[0x41c128] main +120
[0x7ffff18fc780] __libc_start_main +208
[0x40ff7a] _start +42
[0x0] ???
make: *** [Makefile:93: compiler_spec] Error 11
```
