From: "cwyc" <cwyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Thu, 26 Aug 2021 18:19:23 +0000
Message-ID: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828
X-GitHub-Login: cwyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ***Maintainer edit***: :warning: This issue affects [newer revisions of the Raspberry Pi4, and any boards with the BCM2711C0 rather than previous revisions of the BCM2711](https://www.raspberrypi.org/forums/viewtopic.php?p=1910070&sid=6b3045d8783af2db4fcd2d1dad7004e5#p1910070).
>
> **[There is a solution in a Pull Request](https://github.com/NixOS/nixpkgs/pull/139865)**
>
> [There is also a workaround for NixOS systems](https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-918359063)

* * *

### Describe the bug
The generic aarch64 SD image (https://hydra.nixos.org/build/150582927) won't boot on my Raspberry Pi 4B 8GB.

When powered on, it progresses past U-Boot into NixOS Stage 1.
There, it prints the following error message about every second:
```
mmc1: ADMA error: 0x02000000
mmc1: sdhci: =========== SDHCI REGISTER DUMP ============
mmc1: sdhci: Blk size:  0x00008008 | Blk cnt:  0x00000001
mmc1: sdhci: Sys addr:  0x00000000 | Version:  0x00001002
mmc1: sdhci: Argument:  0x00000000 | Trn mode: 0x00000013
mmc1: sdhci: Present:   0x1fff0206 | Host ctl: 0x00000011
mmc1: sdhci: Power:     0x0000000f | Blk gap:  0x00000080
mmc1: sdhci: Wake-up:   0x00000000 | Clock:    0x0000fa07
mmc1: sdhci: Timeout:   0x00000000 | Int stat: 0000000000
mmc1: sdhci: Int enab:  0x03ff100b | Sig enab: 0x03ff100b
mmc1: sdhci: ACmd stat: 0x00000000 | Slot int: 0x00000000
mmc1: sdhci: Caps:      0x45ee6432 | Caps_1:   0x0000a525
mmc1: sdhci: Cmd:       0x0000333a | Max curr: 0x00080008
mmc1: sdhci: Resp[0]:   0x00000920 | Resp[1]:  0x00e6cf7f
mmc1: sdhci: Resp[2]:   0x325b5900 | Resp[3]:  0x00400e00
mmc1: sdhci: Host ctl2: 0x00000008
mmc1: sdhci: ADMA Err:  0x00000001 | ADMA Ptr: 0xc3000200
mmc1: sdhci: ============================================
mmc1: sdhci: c3000200: DMA 0xf3403000, LEN 0x0008, Attr=0x21
mmc1: sdhci: c3000208: DMA 0x00000000, LEN 0x0000, Attr=0x03
mmc1: error -5 whilst initialising SD card
```
And it finally fails mounting the root partition:
```
Timed out waiting for device /dev/disk/by-label/NIXOS_SD, trying to mount anyway.
mounting /dev/disk/by-label/NIXOS_SD on /...
mount: mounting /dev/disk/by-label/NIXOS_SD on /mnt-root/ failed: No such file or directory

An error occured in stage 1 of the boot process, which must mount the
root filesystem on '/mnt-root' then start stage 2. Press one
of the following keys:

  r) to reboot immediately
  *) to ignore the error and contine
```
This happens with `sd_image` and `sd_image_new_kernel` images, and I've also tried building it with `boot.kernelPackages = pkgs.linuxPackages_rpi4;`.
However, Raspberry Pi OS boots successfully when flashed onto the same SD card. Using that, I've run `rpi-update`, which has not fixed the problem.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Download and decompress https://hydra.nixos.org/build/150582927
2. Flash it onto an SD card
3. Insert it into a Raspberry Pi 4B, and power it on

### Expected behavior
It should boot to the login screen.

### Additional context
These links might be relevant:
https://www.raspberrypi.org/forums/viewtopic.php?t=314845

> I think the problem is that the CM4, like newer Pi 4s, has a BCM2711C0. They differ in that the EMMC2 interface is on the ARM (not VPU) memory bus, so the (dma-)ranges property is different.

https://archlinuxarm.org/forum/viewtopic.php?t=15422&p=67103

### Notify maintainers

@samueldr

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

(n/a, can't boot)

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: 
  - nixos/modules/installer/sd-card/sd-image-aarch64.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135828
