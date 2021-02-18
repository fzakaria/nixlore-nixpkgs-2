From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] U-Boot: Adds Orange Pi Zero build
Date: Thu, 18 Feb 2021 07:21:05 +0000
Message-ID: <113556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113556
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This allows someone to build U-Boot for the Orange Pi Zero and therefore boot NixOS on it. It can be merged immediately as U-Boot has supported this board since U-Boot v2017.03 [according to the wiki](https://linux-sunxi.org/Xunlong_Orange_Pi_Zero#Mainline_U-Boot)

### If you want to boot on the Orange Pi Zero using this PR.
```
# Clone my repository and checkout my changes branch
git clone https://github.com/MatthewCroughan/nixpkgs.git
git checkout add-ubootOrangePiZero

# Cross compile U-Boot
nix-build -I ./ -v -A pkgsCross.armv7l-hf-multiplatform.ubootOrangePiZero

# Flash the NixOS Installer image for 
# for armv7l You can get it from here:
# https://github.com/qolii/nixpkgs/releases/tag/sd-image-ARMv7-68aad73
dd if=<armv7l-installer-image> of=/dev/mmcblkX

# Flash U-Boot over top the NixOS Installer image
dd if=u-boot-sunxi-with-spl.bin of=/dev/mmcblkX bs=1024 seek=8
```
The board should now boot into the NixOS installer image, this can be verified over serial.
Since this board only has 256-512MB of ram, you will need to use a swapfile in order to install NixOS with `nixos-install`.
```
fallocate -l 2G /swapfile
chmod 600 /swapfile
mkswap /swapfile
swapon /swapfile
```
# U-Boot log
```
U-Boot SPL 2021.01 (Jan 11 2021 - 18:11:43 +0000)
DRAM: 256 MiB
Trying to boot from MMC1


U-Boot 2021.01 (Jan 11 2021 - 18:11:43 +0000) Allwinner Technology

CPU:   Allwinner H3 (SUN8I 1680)
Model: Xunlong Orange Pi Zero
DRAM:  256 MiB
MMC:   mmc@1c0f000: 0, mmc@1c10000: 1
Loading Environment from FAT... *** Warning - bad CRC, using default environment

In:    serial
Out:   serial
Err:   serial
Net:   phy interface0
eth0: ethernet@1c30000
starting USB...
Bus usb@1c1a000: USB EHCI 1.00
Bus usb@1c1a400: USB OHCI 1.0
Bus usb@1c1b000: USB EHCI 1.00
Bus usb@1c1b400: USB OHCI 1.0
scanning bus usb@1c1a000 for devices... 1 USB Device(s) found
scanning bus usb@1c1a400 for devices... 1 USB Device(s) found
scanning bus usb@1c1b000 for devices... 1 USB Device(s) found
scanning bus usb@1c1b400 for devices... 1 USB Device(s) found
       scanning usb for storage devices... 0 Storage Device(s) found
Hit any key to stop autoboot:  0 
switch to partitions #0, OK
mmc0 is current device
Scanning mmc 0:1...
Found /extlinux/extlinux.conf
Retrieving file: /extlinux/extlinux.conf
841 bytes read in 3 ms (273.4 KiB/s)
1:    NixOS - Default
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113556
base-commit: 4ef6da455e926b87d1923c324306e9dc1da8e371
