From: "joshchngs" <joshchngs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] libcxx: link correct libcxxabi version
Date: Tue, 15 Nov 2022 02:25:09 +0000
Message-ID: <201268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201268
X-GitHub-Login: joshchngs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This is a follow-up to @stephank's PR here: https://github.com/NixOS/nixpkgs/pull/196909
Firstly, skip the dylib fixups introduced in that PR for symlinks. This is the same behaviour as the standard `fixDarwinDylibNames` hook.

The main change is to do the same fixup on libc++.dylib as done on libc++abi.dylib
Current behaviour emits a `/nix/store/$hash-libc++-$version/lib/libc++.dylib` which loads libc++abi from the build stdenv, which on Darwin is `/nix/store/$hash-libcxx-11.1.0/lib/libc++abi.dylib` – not necessarily the correct version.

Combined with the symlink breakage, using `llvmPackages_14.libcxxStdenv` in my flake causes dyld to partially load 2 copies of libc++abi. It only seems to load the BSS segment twice, so *most* things work, apart from a very subtle bug inside `std::current_exception()`.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/201268
base-commit: fd83da2b640e05c6dd14fad4b741714b069ae0d7
