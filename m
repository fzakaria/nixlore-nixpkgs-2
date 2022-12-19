From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Mon, 19 Dec 2022 01:19:38 +0000
Message-ID: <195606.c1356948988@nixpkgs.nixlore.dev>
In-Reply-To: <195606@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#issuecomment-1356948988
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies if you know the below already. Throwing in an x86 darwin build of the latest here. Looks like a similar ld error.
```
ld: warning: dylib (/nix/store/z1d2x7ybr06vi5czzr27vsd5j77sc6qw-libiconv-50/lib/libiconv.dylib) was built for newer macOS version (10.12) than being linked (10.11)
```
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/ii163yvg5qxqqmfczyadb05z51wjnqpn-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j12 SHELL=/nix/store/2198gb5ws3cyma9cxrx3clq6p83781kc-bash-5.1-p16/bin/bash CRYSTAL_CONFIG_VERSION=1.2.2 progress=1 all docs release=1
Using /nix/store/5axyk93lvvxwzjpsgwrihzmzw4lxm6cm-llvm-13.0.1-dev/bin/llvm-config [version=13.0.1]
clang++ -c  -o src/llvm/ext/llvm_ext.o src/llvm/ext/llvm_ext.cc -I/nix/store/5axyk93lvvxwzjpsgwrihzmzw4lxm6cm-llvm-13.0.1-dev/include -std=c++14 -stdlib=libc++  -fno-exceptions -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS ->CRYSTAL_CONFIG_BUILD_COMMIT="" CRYSTAL_CONFIG_PATH='$ORIGIN/../share/crystal/src' SOURCE_DATE_EPOCH="1671412426" CRYSTAL_CONFIG_LIBRARY_PATH='$ORIGIN/../lib/crystal' ./bin/crystal build --single-module --release --progress --t>[1/13] Parse                             ^M[1/13] Parse                             ^M[2/13] Semantic (top level)              ^M[2/13] Semantic (top level)              ^M[3/13] Semantic (new)                    ^M[3/13] Sema>ld: warning: dylib (/nix/store/z1d2x7ybr06vi5czzr27vsd5j77sc6qw-libiconv-50/lib/libiconv.dylib) was built for newer macOS version (10.12) than being linked (10.11)
ld: warning: dylib (/nix/store/z1d2x7ybr06vi5czzr27vsd5j77sc6qw-libiconv-50/lib/libiconv-nocharset.dylib) was built for newer macOS version (10.12) than being linked (10.11)
ld: warning: dylib (/nix/store/z1d2x7ybr06vi5czzr27vsd5j77sc6qw-libiconv-50/lib/libcharset.1.dylib) was built for newer macOS version (10.12) than being linked (10.11)
Undefined symbols for architecture x86_64:
  "___darwin_check_fd_set_overflow", referenced from:
      _select_add in libevent.a(select.o)
      _select_del in libevent.a(select.o)
      _select_dispatch in libevent.a(select.o)
ld: symbol(s) not found for architecture x86_64
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
Error: execution of command failed with code: 1: `clang "${@}" -o /private/tmp/nix-build-crystal-1.2.2.drv-0/tmp.COQvbMvS2e/private-tmp-nix-build-crystal-1.2.2.drv-0-source-src-ecr-process.cr/macro_run  -rdynamic -L/nix/store/>make: *** [Makefile:168: .build/crystal] Error 1
```
Result of `nixpkgs-review pr 195606` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  13 packages failed to build:

- ameba
- crystal (crystal_1_6)
- crystal2nix
- crystal_1_2
- icr
- invidious
- kakoune-cr
- lucky-cli
- mint
- oq
- scry
- shards (shards_0_17)
- thicket
