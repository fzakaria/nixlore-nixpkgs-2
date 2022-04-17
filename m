From: "lxwntr" <lxwntr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] sdrangel: 6.18.1 -> 6.20.3
Date: Sun, 17 Apr 2022 16:52:02 +0000
Message-ID: <169078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169078
X-GitHub-Login: lxwntr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- Updated SDRangel to latest version: https://github.com/f4exb/sdrangel/releases
- Added newly required dependency: qtwebengine (enables 3D maps)
- Updated cmake flags to match upstream build documentation (RX sample rate)

Additional changes, each in its own commit:

- Added optional support for (unfree) sdrplay (better gain control than using soapysdr)
- Added all upstream-documented (optional) dependencies that are already packaged
- Added package: dab_lib for DAB/DAB+ radio decoding
- Added package: dsdcc for decoding of various digital voice modes (DMR, D-Star, etc.)
- Added package: aptdec for decoding of NOAA satellite imagery
- Added package: sgp4 for calculation of satellite orbits
- Added package: libmirisdr-4 for full open-source support of SDRPlay RSP1, RSP1A and RSP2

Not added:
- Additional (optional) QT dependencies for 2D maps because [they cause SDRangel to hang](https://github.com/f4exb/sdrangel/issues/1169)
- These are: qtgraphicaleffects, qtquickcontrols2
- Note: this is not new, maps are not working in the current nixpkgs version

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/169078
base-commit: 312d9a00132ccd0b07890089bde714eaca08ea6f
