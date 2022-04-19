From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] cc wrapper: fix a minor problem in cc-wrapper
Date: Tue, 19 Apr 2022 13:04:01 +0000
Message-ID: <169327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169327
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**This comment is outdated, check https://github.com/NixOS/nixpkgs/pull/169327#issuecomment-1409711315 for latest description of this PR.**

###### Description of changes

I made two minor changes to `cc-wrapper`

1.  When `cc-wrapper` tests languages, it only tests `-x c++` flag but ignoring the `-xc++` flag. I add the case.
2.  `clang` provides a flag `-cxx-isystem` to specify headers only for c++ (It works for all `llvm` version in nixpkgs. These paths are ignored for c program). Therefore we don't need to manual test for language then adding `-isystem` flag in wrapper, just use `-cxx-isystem`.

    This change fixes a case. When compiling a cpp file using `clang` such as `clang test.cpp -stdlib=stdc++ -lstdc++`, normal clang succeed but this wrapper fails. Although `clang` can recognize it's cpp, but this wrapper doesn't add `-isystem <path to c++ header>` since the wrapper doesn't detect the `-x c++` flag.

Besides, I thick some further changes should be made. In other linux system (such as arch linux), libraries such as `-lc++`, `-lc++abi` needed be added manually when using `clang` instead of `clang++` to compile c++ programs, even if `-x c++` is specified. But in this wrapper, these flags are added automatically when using `clang -x c++`. To have consistent behavior with normal clang (I mean clang built from source), additional testing and flag adding for c++ should be removed. If you maintainers think that makes sense, please comment under this PR. Then I'll make a PR to do the further change.

ref: https://releases.llvm.org/13.0.0/tools/clang/docs/ClangCommandLineReference.html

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/169327
base-commit: bce7cbc295629ca9000e655ed93b61b5b36c835c
