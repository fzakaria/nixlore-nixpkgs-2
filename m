From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs: use `llvmPackages_14` from `apple_sdk_11_0`
Date: Thu, 07 Sep 2023 18:17:16 +0000
Message-ID: <253892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253892
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Explicitly pull in `llvmPackages_14` from `apple_sdk_11_0` for Emacs. This should pull in the correct `Libsystem` headers and resolve the remaining compilation issues related to the new SDK.

Tested:
- `emacs28-macport.withPackages`
  - Under a `nix repl` (`nix repl --expr 'import ./.{system="x86_64-darwin";}'`), evaluate `:b emacs28-macport.pkgs.withPackages (epkgs: with epkgs.melpaStablePackages; [ magit ])`
  - `result/bin/emacs -nw --batch --eval '(print (progn (package-initialize) (magit-version)))'` yields `"3.3.0"`, indicating that Magit has been correctly installed
- `emacs28-macport`
  - Builds correctly under Rosetta x86_64, `result/Applications/Emacs.app` contains an `Info.plist`
  - App bundle opens correctly

I've only tested this under Rosetta on an ARM Mac, so I'd appreciate any testing from those on Intel Macs.

Resolves #253502.

CC @sixtysecrun, @knl, @AndersonTorres

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [X] x86_64-darwin
  - [X] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/253892
base-commit: b8c871475afd0e529f1e2bc6f56763d2b9487f25
