From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Latest kernel aarch64 SD card image fails to boot from USB on Raspberry Pi 4
Date: Sat, 30 Oct 2021 19:29:16 +0000
Message-ID: <143884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143884
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The "nixos.sd_image_new_kernel.aarch64-linux" image from unstable channel fails to boot when flashed to a USB drive. The boot process hangs early in the boot process.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Flash [this image](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.sd_image_new_kernel.aarch64-linux) to a USB drive. The tested build is [build 156837727](https://hydra.nixos.org/build/156837727).
2. If using UART, update `/boot/extlinux/extlinux.conf` and change `ttyS0` to `ttyS1`.
3. Plug this drive to a RPi 4 with updated EEPROM. Power it on.

### Expected behavior
The image boots to the shell.

### Screenshots
The boot process hangs with the following boot message, logged from UART:

[RPi4HangBoot.txt](https://github.com/NixOS/nixpkgs/files/7447475/RPi4HangBoot.txt)

The boot proceeds from U-Boot to the kernel, but then hangs there.

### Additional context

According to [1], it seems like in 5.14 the option `CONFIG_RESET_RASPBERRYPI` is demoted from `y` to `m`. The same email seems to suggest that the module (`reset-raspberry.ko`) is needed for USB to work. I checked the initrd of the image; the module isn't there. So, I guess if this module is included in the initrd, it could fix the problem. I'll try to create a PR to do that.

[1] https://www.spinics.net/lists/arm-kernel/msg920676.html

### Notify maintainers

Assumes that `nixos/modules/profiles/all-hardware.nix` is how kernel modules is included in the SD card image: @samueldr
Also tag SD card installer file for good measure: @petabyteboy

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
-- Not applicable, image does not boot.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143884
