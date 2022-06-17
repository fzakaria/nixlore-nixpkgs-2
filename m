From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [Backport release-22.05] RStudio: 1.4.1717 -> 2022.02.3+492
Date: Fri, 17 Jun 2022 15:02:51 +0000
Message-ID: <178033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178033
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Backport of Pull-Request #177021.

RStudio is broken in 22.05. The used version is more than one year old and the same error occur on fedora and arch linux.  As I mentioned in the Pull-Request, the build of the old version is not possible because of a stricter behavior of gcc 11 an above:
See [here](https://hydra.nixos.org/log/wlw4ba7rzharm7g3rp1f2xz2r8b0xg7s-RStudio-1.4.1717.drv)
```
In file included from /nix/store/jxppx178fi32y7p52mkmrzvxyxm3xfca-glibc-2.34-210-dev/include/signal.h:328,
                 from /build/source/src/cpp/tests/cpp/tests/vendor/catch.hpp:8039,
                 from /build/source/src/cpp/tests/cpp/tests/TestMain.hpp:24,
                 from /build/source/src/cpp/tests/cpp/tests/TestMain.cpp:19:
/build/source/src/cpp/tests/cpp/tests/vendor/catch.hpp:10827:58: error: call to non-'constexpr' function 'long int sysconf(int)'
10827 |     static constexpr std::size_t sigStackSize = 32768 >= MINSIGSTKSZ ? 32768 : MINSIGSTKSZ;
      |                                                          ^~~~~~~~~~~
In file included from /nix/store/jxppx178fi32y7p52mkmrzvxyxm3xfca-glibc-2.34-210-dev/include/bits/sigstksz.h:24,
                 from /nix/store/jxppx178fi32y7p52mkmrzvxyxm3xfca-glibc-2.34-210-dev/include/signal.h:328,
                 from /build/source/src/cpp/tests/cpp/tests/vendor/catch.hpp:8039,
                 from /build/source/src/cpp/tests/cpp/tests/TestMain.hpp:24,
                 from /build/source/src/cpp/tests/cpp/tests/TestMain.cpp:19:
/nix/store/jxppx178fi32y7p52mkmrzvxyxm3xfca-glibc-2.34-210-dev/include/unistd.h:640:17: note: 'long int sysconf(int)' declared here
  640 | extern long int sysconf (int __name) __THROW;
      |                 ^~~~~~~
In file included from /build/source/src/cpp/tests/cpp/tests/TestMain.hpp:24,
                 from /build/source/src/cpp/tests/cpp/tests/TestMain.cpp:19:
/build/source/src/cpp/tests/cpp/tests/vendor/catch.hpp:10886:45: error: size of array 'altStackMem' is not an integral constant-expression
10886 |     char FatalConditionHandler::altStackMem[sigStackSize] = {};
      |                                             ^~~~~~~~~~~~
make[2]: *** [src/cpp/shared_core/CMakeFiles/rstudio-shared-core-tests.dir/build.make:76: src/cpp/shared_core/CMakeFiles/rstudio-shared-core-tests.dir/__/tests/cpp/tests/TestMain.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:433: src/cpp/shared_core/CMakeFiles/rstudio-shared-core-tests.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
```
Also R and its libraries changed in release-22.05 so there are additional errors which does not occur in the hydra build, but in my first attempt to fix it. So it is easier to upgrade the whole version.

I am using RStudio already on release-22.05 and tested it there mainly. It works as intended.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/178033
base-commit: f919a40e544da31a3b4b42e87cf30a5078c2b09c
