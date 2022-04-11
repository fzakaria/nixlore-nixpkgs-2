From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc_filesystem: broken on master
Date: Mon, 11 Apr 2022 17:43:32 +0000
Message-ID: <168298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168298
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
old version isn't building anymore. Fixed in #167301

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build nixpkgs#ghc_filesystem`
2. failure

### Expected behavior
should not be broken

### Screenshots
```
cmake: enabled parallel building
building
build flags: -j2 -l2 SHELL=/nix/store/ld19k12mf0pa42ff43qs3sizamp09f03-bash-5.1-p16/bin/bash
[  4%] Building CXX object test/CMakeFiles/filesystem_test.dir/filesystem_test.cpp.o
In file included from /nix/store/s393w27vf3s9sz6qll0ji54cjys4gf01-glibc-2.34-115-dev/include/signal.h:328,
                 from /nix/store/s393w27vf3s9sz6qll0ji54cjys4gf01-glibc-2.34-115-dev/include/sys/param.h:28,
                 from /build/source/include/ghc/filesystem.hpp:51,
                 from /build/source/test/filesystem_test.cpp:62:
/build/source/test/catch.hpp:7860:58: error: call to non-'constexpr' function 'long int sysconf(int)'
 7860 |     constexpr static std::size_t sigStackSize = 32768 >= MINSIGSTKSZ ? 32768 : MINSIGSTKSZ;
      |                                                          ^~~~~~~~~~~
In file included from /nix/store/s393w27vf3s9sz6qll0ji54cjys4gf01-glibc-2.34-115-dev/include/bits/sigstksz.h:24,
                 from /nix/store/s393w27vf3s9sz6qll0ji54cjys4gf01-glibc-2.34-115-dev/include/signal.h:328,
                 from /nix/store/s393w27vf3s9sz6qll0ji54cjys4gf01-glibc-2.34-115-dev/include/sys/param.h:28,
                 from /build/source/include/ghc/filesystem.hpp:51,
                 from /build/source/test/filesystem_test.cpp:62:
/nix/store/s393w27vf3s9sz6qll0ji54cjys4gf01-glibc-2.34-115-dev/include/unistd.h:640:17: note: 'long int sysconf(int)' declared here
  640 | extern long int sysconf (int __name) __THROW;
      |                 ^~~~~~~
In file included from /build/source/test/filesystem_test.cpp:85:
/build/source/test/catch.hpp:7919:45: error: size of array 'altStackMem' is not an integral constant-expression
 7919 |     char FatalConditionHandler::altStackMem[sigStackSize] = {};
      |                                             ^~~~~~~~~~~~
make[2]: *** [test/CMakeFiles/filesystem_test.dir/build.make:76: test/CMakeFiles/filesystem_test.dir/filesystem_test.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:134: test/CMakeFiles/filesystem_test.dir/all] Error 2
make: *** [Makefile:146: all] Error 2
```
https://hydra.nixos.org/build/172075123/nixlog/2

### Additional context
https://github.com/NixOS/nixpkgs/pull/167301

### Notify maintainers
wake up @lourkeur

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.32, NixOS, 22.05 (Quokka), 22.05.20220410.665bb90`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - nixpkgs: `/etc/nix/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168298
