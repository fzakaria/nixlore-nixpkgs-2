From: "tstat" <tstat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] raspberrypi-wireless-firmware: fix broken firmware symlink
Date: Sat, 11 Mar 2023 02:42:40 +0000
Message-ID: <220590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220590
X-GitHub-Login: tstat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Wireless firmware for the Raspberry Pi 4b is a broken symlink.

[`brcmfmac43455-sdio.bin`](https://github.com/RPi-Distro/firmware-nonfree/blob/541e5a05d152e7e6f0d9be45622e4a3741e51c02/debian/config/brcm80211/brcm/brcmfmac43455-sdio.bin) links to a non-existent file: `../cypress/cyfmac43455-sdio.bin`.  This is intentional; RaspberryPi OS creates `cyfmac43455-sdio.bin` with a script (see [this issue](https://github.com/RPi-Distro/firmware-nonfree/issues/26)). This PR follows suit and links `cyfmac43455-sdio.bin` to `cyfmac43455-sdio-standard.bin`.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/220590
base-commit: 419d7f9c8d961c75863897323e67c211559361ec
