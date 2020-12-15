From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] rust: cleanup, use correct llvm version
Date: Tue, 15 Dec 2020 11:36:59 +0000
Message-ID: <106886.c745233419@nixpkgs.nixlore.dev>
In-Reply-To: <106886@nixpkgs.nixlore.dev>
References: <106886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106886#issuecomment-745233419
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building
build flags: -j8 -l8 SHELL=/nix/store/x9mh477dvw0929zgbpkvpxqy4ifdh5qj-bootstrap-tools/bin/bash
Makefile:153: target '/lib' given more than once in the same rule
cc  -r  -Os -mmacosx-version-min=10.6 -mdynamic-no-pic -nostdlib -keep_private_externs start.s crt.c dyld_glue.s -o crt1.v1.o  -DCRT -DOLD_LIBSYSTEM_SUPPORT
cc  -r  -Os -mmacosx-version-min=10.6 -nostdlib -keep_private_externs start.s crt.c dyld_glue.s -o crt1.v2.o  -DCRT
cc  -r  -Os -mmacosx-version-min=10.6 -nostdlib -keep_private_externs start.s crt.c -o crt1.v3.o  -DADD_PROGRAM_VARS
cc  -r  -Os -mmacosx-version-min=10.6 -nostdlib -keep_private_externs start.s crt.c -o crt1.v4.o  -DADD_PROGRAM_VARS
cc  -r  -Os -mmacosx-version-min=10.6 -nostdlib -keep_private_externs start.s crt.c dyld_glue.s -o gcrt1.o  -DGCRT  -DOLD_LIBSYSTEM_SUPPORT
cc  -r  -Os -static -Wl,-new_linker -nostdlib -keep_private_externs start.s crt.c -o crt0.o
cc  -r  -Os -mmacosx-version-min=10.6  -nostdlib -keep_private_externs dyld_glue.s icplusplus.c -o dylib1.v1.o  -DCFM_GLUE
cc  -r  -Os -mmacosx-version-min=10.6  -nostdlib -keep_private_externs dyld_glue.s -o dylib1.v2.o  -DCFM_GLUE
ld: unknown option: -dynamic-linker=/usr/lib/dyld
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:95: dylib1.v2.o] Error 1
make: *** Waiting for unfinished jobs....
ld: unknown option: -dynamic-linker=/usr/lib/dyld
ld: unknown option: -dynamic-linker=/usr/lib/dyld
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:81: crt1.v4.o] Error 1
make: *** [Makefile:78: crt1.v3.o] Error 1
ld: unknown option: -dynamic-linker=/usr/lib/dyld
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:92: dylib1.v1.o] Error 1
ld: unknown option: -dynamic-linker=/usr/lib/dyld
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:75: crt1.v2.o] Error 1
ld: unknown option: -dynamic-linker=/usr/lib/dyld
ld: unknown option: -dynamic-linker=/usr/lib/dyld
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:72: crt1.v1.o] Error 1
make: *** [Makefile:84: gcrt1.o] Error 1
builder for '/nix/store/hqvjmq7vf02nga19k601cv6dj65n69nw-Csu-osx-10.11.6.drv' failed with exit code 2
building '/nix/store/5avxzv1d2aywyc69zmjxf9pfqapihxyc-ICU-osx-10.10.5.drv'...
cannot build derivation '/nix/store/i5x7vi3d5m3w95ihkrvrzw7xcyjj0mln-Libsystem-osx-10.12.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b0c4lxgp0ady3rq62p4wp563azh3k7dj-binutils-wrapper-2.31.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f8j0iymlvpgdxqqlvkhglklmiwb3sdrx-binutils-wrapper-2.31.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8bpxmh59vh3vzc6r1dzxww6dxm36ma34-bootstrap-stage0-clang-wrapper-7.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xais42qx0870k45mpg0dxzxcxx7r4dnb-bootstrap-stage0-clang-wrapper-7.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z04dxvzgf9w3ajsckkgfws565wcmagj8-bootstrap-stage2-stdenv-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rvvjy3w4rnlrlyq44yhjnf3m3363160v-bootstrap-stage3-stdenv-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nkdzrzzyi3vl6fw3a48cyf4ym244jjmy-clang-wrapper-7.1.0.drv': 1 dependencies couldn't be built
building '/nix/store/cfaj8qgr4fy15r03zw48cav3hqp1lpn6-gnum4-1.4.18.drv'...
cannot build derivation '/nix/store/ka6j6p8gpnfwddkjd3sqr4xb29fb3fa0-perl-5.32.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mb10f0l1q7397n1lpi9acn8312v1ivjz-stdenv-darwin.drv': 1 dependencies couldn't be built
error: build of '/nix/store/mb10f0l1q7397n1lpi9acn8312v1ivjz-stdenv-darwin.drv', '/nix/store/ssmyi88945j5api6hyzd3ikpdy0yxvs7-bash-interactive-4.4-p23.drv', '/nix/store/v3jdzpd3s9phyj26h9rw44jxgxbw0a1g-bash-4.4-p23.drv' failed
$ git worktree prune
```
