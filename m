From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] clang-tools: move into llvmPackages
Date: Sat, 17 Sep 2022 19:03:18 +0000
Message-ID: <191698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191698
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Format the Nix expression of `clang-tools` using `nixfmt`, in accordance with NixOS/rfcs#166.

Move the The clang-tools expression folder under `llvm/common` and `clang-tools` package under `llvmPackages`.

Move `clang-tools_<version>` into `aliases.nix`, specifying as `llvmPackages_<version>.clang-tools`.

~Provide `clang-tools-python` that links and wraps executables from `clang-unwrapped.python` output. If applied, users will be able to enjoy `git clang-format` with `clang-tools-python` installed (or introduced inside Nix shell).~

~As for `"${clang-unwrapped.python}/bin/scan-view"`, it depends on the relative module inside `"../share"`. The dependent module of `scan-view`, `ScanView.py`, is currently not moved into `clang-unwrapped.python`, which will be fixed by the staging PR #191801.~

Cc:
@Patryk27 clang-tools maintainer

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage) (The 24 updated packages will take some time to build.)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`) (Tested git-clang-format, but not scan-view)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/191698
base-commit: 6f92eb191972631d065864c96726394701e947f2
