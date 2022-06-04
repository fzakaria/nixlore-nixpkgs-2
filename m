From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] clang-tools: don't hardcode list of tools & provide multiple versions
Date: Sat, 04 Jun 2022 14:53:45 +0000
Message-ID: <176254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176254
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The first commit improves clang-tools' build script, so that instead of hard-coded list of tools:
```bash
for tool in \
  clang-apply-replacements \
  clang-check \
  clang-format \
  clang-rename \
  clang-tidy
```
... we distinguish between tools & non-tools using a regular expression:
```bash
for tool in $unwrapped/bin/clang-*; do
  # ...
  if [[ ! $tool =~ ^clang\-[a-zA-Z_\-]+$ ]]; then
```

The second commit introduces small refactoring in `all-packages.nix`, so that LLVM-based derivations are sorted the same way, plus adds different version-variants of clang-tools (such as `clang-tools_12`,` clang-tools_13` etc.), so that people can use newer (or older) `clang-tools` as they wish; the derivation's naming convention follows other LLVM tools (`clang_12`, `clang_13` etc.).

Closes https://github.com/NixOS/nixpkgs/issues/171901 (well, we don't actually bump clang-tools here, but we _do_ provide `clang-tools_14`; that follows the convention that LLVM-related things without version suffix refer to `llvmPackages_latest`)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/176254
base-commit: 4ae74bbc9489c37c2c53b15e600dbdcf0c33ba32
