From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] uboot: increase rpi kernel size patch
Date: Wed, 29 Sep 2021 01:54:47 +0000
Message-ID: <139825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139825
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
When trying to boot my Pi 4B with a fresh [sd img from hydra](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.sd_image.aarch64-linux), i got an `ERROR: RD image overlaps OS image (OS=0x200000..0x3100000)`, that would end up in a `Cannot load any image` error, preventing the boot process altogether. Which seems to be similar to https://github.com/NixOS/nixpkgs/issues/97064

Following @samueldr's [recommendation](https://matrix.to/#/!RjBlCIbsLDzHBIzmaA:nixos.org/$vfRFgZv-8WOUUdMqua9zvgpNPJhmnXveZ09I6Ad2_jM?via=nixos.org&via=matrix.org&via=nixos.dev), i've increased the patch's offset by 8MB.

I can confirm compiling it with `nix build` and moving the resulting `u-boot.bin` to the firmware partition on my sd card as `u-boot-rpi4.bin` completely solves the issue on my pi.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/139825
base-commit: 895f3956d266e2e90b66d03ea97ebc082bffd12c
