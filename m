From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] python3Packages.{pyqt3d,pyqtchart,pyqtdatavisualization}: init; python3Packages.pyqt5: add options
Date: Sun, 07 May 2023 16:21:00 +0000
Message-ID: <230545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230545
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

~Init PyQt5-stubs with its dependencies. It is needed for future packaging of [nitrokey-app2](https://github.com/Nitrokey/nitrokey-app2).~

Due to its "uncleanliness", I removed pyqt5-stubs from this PR and leave only its dependencies.
If this gets merged, I will create a new PR for nitrokey-app2 and add its required pyqt5-stubs only there, but not to python3Packages.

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
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
  *See results at the end.*
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

----

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages built:

- python310Packages.pyqt3d
- python310Packages.pyqt3d.dev
- python310Packages.pyqt3d.dist
- python310Packages.pyqt5-stubs
- python310Packages.pyqt5-stubs.dist
- python310Packages.pyqtchart
- python310Packages.pyqtchart.dev
- python310Packages.pyqtchart.dist
- python310Packages.pyqtdatavisualization
- python310Packages.pyqtdatavisualization.dev
- python310Packages.pyqtdatavisualization.dist
- python311Packages.pyqt3d
- python311Packages.pyqt3d.dev
- python311Packages.pyqt3d.dist
- python311Packages.pyqt5-stubs
- python311Packages.pyqt5-stubs.dist
- python311Packages.pyqtchart
- python311Packages.pyqtchart.dev
- python311Packages.pyqtchart.dist
- python311Packages.pyqtdatavisualization
- python311Packages.pyqtdatavisualization.dev
- python311Packages.pyqtdatavisualization.dist

---
GitHub: https://github.com/NixOS/nixpkgs/pull/230545
base-commit: 220b3a245c665ff65ac1c59483f821e63227916d
