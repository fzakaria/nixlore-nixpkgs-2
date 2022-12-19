From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Added option to build xgboost with FederatedML
Date: Mon, 19 Dec 2022 23:40:13 +0000
Message-ID: <206944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206944
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Added option to build with support for FederatedML. Unit tests are only available in the python package downstream. The FedML version fails to build on aarch64-darwin, but I doubt was meant to run to run there in any case.

@trivialfis - Should FedML build on darwin systems? If so is there an easy workaround? The error is below. From what I read, darwin simply doesn't support the --exclude-libs option.
```
[ 62%] Building CXX object CMakeFiles/testxgboost.dir/tests/cpp/common/test_monitor.cc.o
[ 63%] Linking CXX executable /tmp/nix-build-xgboost-1.7.2.drv-0/source/xgboost
ld: unknown option: --exclude-libs
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/runxgboost.dir/build.make:294: /tmp/nix-build-xgboost-1.7.2.drv-0/source/xgboost] Error 1
make[1]: *** [CMakeFiles/Makefile2:268: CMakeFiles/runxgboost.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 63%] Building CXX object CMakeFiles/testxgboost.dir/tests/cpp/common/test_numeric.cc.o
```
###### Things done

- Built on platform(s)
  - [X] x86_64-linux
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/206944
base-commit: 89f4a5ab26ccf534a10a0e856f9e41ffc396fb20
