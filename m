From: "npatsakula" <npatsakula@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP: llvm-bolt: init at 14.0.1
Date: Mon, 11 Jul 2022 13:43:50 +0000
Message-ID: <181108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181108
X-GitHub-Login: npatsakula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description

Unstable implementation of this proposal:
https://github.com/NixOS/nixpkgs/issues/176536

###### Current state

I am not fluent with NIX and I need help to build subproject. Current error:
```text
error: builder for '/nix/store/chjids0zrr42z2jv7z7zc0lfiqqvxmfk-llvm-14.0.1.drv' failed with exit code 1;
       last 10 log lines:
       > -- Detecting CXX compile features
       > -- Detecting CXX compile features - done
       > -- bolt project is enabled
       > CMake Error at CMakeLists.txt:136 (message):
       >   LLVM_ENABLE_PROJECTS requests bolt but directory not found:
       >   /build/llvm-src-14.0.1/llvm/../bolt
       >
       >
       > -- Configuring incomplete, errors occurred!
       > See also "/build/llvm-src-14.0.1/llvm/build/CMakeFiles/CMakeOutput.log".
       For full logs, run 'nix log /nix/store/chjids0zrr42z2jv7z7zc0lfiqqvxmfk-llvm-14.0.1.drv'.
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/181108
base-commit: e2f14dd31a02ca8a1345081ee8d42426effbc6d6
