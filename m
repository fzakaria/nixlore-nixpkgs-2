From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] U-Boot: Adds Orange Pi 3 build
Date: Wed, 03 Feb 2021 04:39:17 +0000
Message-ID: <111700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111700
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### **This PR will function when U-Boot have released [`v2021.04` where Orange Pi 3 support has been upstreamed](https://github.com/u-boot/u-boot/commit/c81877a919d2ae214650b4f10b862dd62f0284a7):**

###### Motivation for this change

Getting NixOS bootable on the Orange Pi 3 along with Wiki documentation.

This adds a new attrname (attribute name) called `armTrustedFirmwareAllwinnerH6` that is necessary to make ATF (Arm Trusted Firmware) function on this board. This new attrname sets `platform = "sun50i_h6"` unlike `armTrustedFirmwareAllwinner` which sets only `sun50i_a64`. This ignores [this section of the U-Boot README from Sunxi](https://github.com/u-boot/u-boot/blob/e72a6be4fc071930016903638e1e493ab5d3be8a/board/sunxi/README.sunxi64#L54-L56) and assumes that `sun50i_a64` is the only value required for Sunxi boards:

> The platform target "sun50i_a64" covers all boards with either an Allwinner
A64 or H5 SoC (since they are very similar). For boards with an Allwinner H6
SoC use "sun50i_h6".

https://github.com/NixOS/nixpkgs/blob/0cbb80e7f162fac25fdd173d38136068ed6856bb/pkgs/misc/arm-trusted-firmware/default.nix#L77-L80

It may be a good idea to change `armTrustedFirmwareAllwinner` to something like `armTrustedFirmwareAllwinnerA64` based on this.

@samueldr suggests the following in IRC:
```
<samueldr> one way I'd like to redesign the trusted firmware derivation may be to either make it an attrset or a function, both serving to ask "configuration xx_yy of ATF please"
<samueldr> so `buildArmTrustedFirmware "sun50i_a64"` or `buildArmTrustedFirmware.sun50i_a64`
<samueldr> uh
<samueldr> or `armTrustedFirmware.sun50i_a64`
<samueldr> the idea being to use exactly the config names
<samueldr> hm, not sure it's worth it
<samueldr> might just want to rename the existing attributes, it's already setup like u-boot is
<samueldr> so instead of S905, Gxbb... instead of Allwinner Sun50iA64 and Sun50iH6
<samueldr> that would more closely mirror the u-boot setup, where the attrnames come from the defconfig built
```
### If you want to boot on the Orange Pi Zero using this PR.
```
# Clone my repository and checkout my changes branch
git clone https://github.com/MatthewCroughan/nixpkgs.git
git checkout add-ubootOrangePi3

# Cross compile U-Boot
nix-build -I ./ -v -A pkgsCross.aarch64-multiplatform.ubootOrangePi3

# Flash the NixOS Installer image for 
# for aarch64 You can get it from here:
# https://hydra.nixos.org/job/nixos/release-20.09/nixos.sd_image.aarch64-linux
dd if=<aarch64-installer-image> of=/dev/mmcblkX

# Flash U-Boot over top the NixOS Installer image
dd if=u-boot-sunxi-with-spl.bin of=/dev/mmcblkX bs=1024 seek=8
```
The board should now boot into the NixOS installer image, this can be verified over serial.
Since this board has little ram, you may need to use a swapfile in order to install NixOS with `nixos-install`.
```
fallocate -l 2G /swapfile
chmod 600 /swapfile
mkswap /swapfile
swapon /swapfile
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111700
base-commit: a3a531071598cad0c604850ad68ea9bb7573612a
