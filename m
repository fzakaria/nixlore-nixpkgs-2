From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] blitz: fix build for darwin
Date: Sun, 14 Nov 2021 04:37:07 +0000
Message-ID: <145854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145854
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

ZHF: #144627

Fix blitz on darwin.

This is complicated enough that it bears a more thorough explanation. It appears the library has switched from autoconf to cmake between versions 1.0.1 (current nixpkgs release) and 1.0.2 (latest release). The release notes say that the autoconf build has been left in for the most recent release, but it had some odd symlinks in it that I didn't know how to fix for the standard build process. I was not confident that the cmake-based build provided the same level of customizability, and perhaps it didn't need to, but that is beyond my understanding.

I was able to pinpoint the failure to an outdated configure script which is included as part of the release, so I believe the best and most conservative course of action is to provide a patch with nixpkgs, because I'm not sure what contributing it back upstream would look like. I would be happy to assist users or maintainers to work on this as they see fit.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/145854
base-commit: f22d2c44a53c5bb96f317a75cf3e820c97fc34e8
