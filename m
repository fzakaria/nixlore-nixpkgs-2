From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] qt6.wrapQtAppsHook: also wrap scripts, pretty error, show hints
Date: Thu, 14 Jul 2022 11:07:08 +0000
Message-ID: <181465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181465
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

**fix: also wrap scripts**

before this patch, wrapQtAppsHook failed to wrap script files
(bash scripts, python scripts, ...)

the checks `isELF $file` and `isMachO $file` dont make sense here

tested with `python3.pkgs.pyqt6_test` from #177530

**pretty error on missing buildInputs**

wrapQtAppsHook requires `buildInputs = [ qt6.qtbase ]`

before

> ```/nix/store/*-hook/nix-support/setup-hook: line 25: qtPluginPrefix: parameter null or not set```
after

> ```wrapQtAppsHook qtHostPathHook: error: qtPluginPrefix is unset. hint: add qt6.qtbase to nativeBuildInputs```
**show hints on missing nativeBuildInputs**

helpful for packaging qt apps

wrapQtAppsHook does not work when qtbase (etc) are only in buildInputs or propagatedBuildInputs

> ```wrapQtAppsHook makeQtWrapper: qtWrapperArgs is empty. hint: add qt6.qtbase to nativeBuildInputs```
> ```wrapQtAppsHook wrapQtApp: qtWrapperArgs is empty. hint: add qt6.qtbase to nativeBuildInputs```
ping @NickCao @nrdxp @kevincox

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
GitHub: https://github.com/NixOS/nixpkgs/pull/181465
base-commit: 6e6436963d558d89c5fb902f4b7a831323ecb9dc
