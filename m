From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cdesktopenv: work around tcl8.6.13 error
Date: Tue, 16 May 2023 03:27:23 +0000
Message-ID: <232148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232148
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
This workaround fixes the CDE build by using Tcl 8.5 instead of 8.6. The build issue seems to have something to do with the es_ES.ISO8859-1 locale (maybe others?) and Tcl 8.6.13. When bisecting the build failure, I found the culprit to be 048bf22a4c1281999528df0ac72a22d4d6fa4e96, but have so far failed to narrow down exactly what happened. It looks like upstream CDE has since migrated the es_ES.ISO8859-1 documentation to use UTF-8 in [`cdesktopenv@9a847f1`](https://sourceforge.net/p/cdesktopenv/code/ci/9a847f1e86d0634a04700e5b4d8b87ab9d2cd1d3/), which might mean that this fix can be removed when CDE is updated (#231519). Unfortunately, I was not able to confirm so far.

Tcl is _only_ used in the `programs/dtdocbook/instant` program used for generating documentation. I was able to confirm using `./result/opt/dt/bin/dthelpview -helpVolume Appmanager` that the documentation still built as-expected on Tcl 8.5. I expect that this should not have any negative consequences on the result.

ZHF: #230712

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/232148
base-commit: c3dc6acd1147fa4bb2da0147b00183d4a1ca2546
