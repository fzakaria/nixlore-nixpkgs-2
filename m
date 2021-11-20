From: "mirrexagon" <mirrexagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] ubootRockPro64/ubootRock64: Combined SD/MMC image and SPI image
Date: Sat, 20 Nov 2021 02:44:28 +0000
Message-ID: <146725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146725
X-GitHub-Login: mirrexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- Install already-built `u-boot-rockchip.bin` combined SD/MMC U-Boot image for Rock64 and RockPro64, to make flashing easier (one image instead of two).
- Make SPI-compatible `spi-idbloader.img` for RockPro64. When flashed along with `uboot-itb`, a RockPro64 can boot the unmodified generic NixOS SD image.
  - Doing the same change for Rock64 didn't work (SPI flash is ignored when booting as though it didn't have the correct block ID header), so I'm just submitting the RockPro64 one for now.
- Add RockPro64/Rock64 console kernel command line to Aarch64 SD image, so the image is is usable out of the box on those boards.
  - I could only get a console if the `ttyS2` entry was first.
- Remove Rock64 config change that has been upstreamed.

See commit messages for more details and flashing instructions.

###### Things done

Testing done mostly with cross-compiled U-Boot.

- RockPro64: Flashed combined SD/MMC image to an SD card, boots fine.
- RockPro64: Flashed SPI image to the board, boots the current unstable latest-kernel Aarch64 generic NixOS SD image: https://hydra.nixos.org/build/158402880
  - You don't get a console unless you add a console line with `ttyS2` to the kernel command line, eg. `console=ttyS2,1500000n8`.
- RockPro64: Built U-Boot on-device (no cross compilation) and flashed resulting SPI images, booted fine.
- Rock64: Tested combined SD/MMC image, boots fine.

- Built on platform(s)
  - [x] x86_64-linux (via `pkgsCross.aarch64-multiplatform`)
  - [x] aarch64-linux (on a RockPro64)
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/146725
base-commit: 821f42f182893e662f4e6d4cda606b09806cbeea
