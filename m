From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Raspberry PI 3: pitft35-resistive device-tree overlay help needed
Date: Thu, 28 Jan 2021 13:05:43 +0000
Message-ID: <111012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111012
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I was able to make Adafruit 3.5" screen board work with Raspberry PI 3B on official Raspberry PI 3 OS Lite.
The changes I needed were
- append `fbcon=map:10 fbcon=font:VGA8x8` to the end of `/boot/cmdline.txt` (first FAT sd card partition)
- make sure /boot/config.txt has
```
dtparam=i2c_arm=on
dtparam=i2s=on
dtparam=spi=on
dtoverlay=pitft35-resistive,rotate=90,speed=32000000,fps=20
```
Note that pitft35-resistive.dtbo was already present in `/boot/overlays`

But I haven't found a way to make this work with NixOS
- dtoverlay at runtime or on nix expressions didn't help
- didn't find `dtoverlay` package to manage overlays at runtime
- couldn't `mkdir /sys/kernel/config/device-tree` as root - getting permission denied
- `/proc/device-tree` is created and has some subdirectories though (unlike official image where `/boot/overlays` is a flat directory with many dtbo files)

Not sure how to proceed debugging this - not getting dynamic overlay support, not really sure on how boot process is staged (u-boot or not, many kernels - first partition and 2nd partition/boot, extlinux, various text files, some of that stuff may be unused though) to try and make sd image closer and closer to the official one for example.

I can build official sd image that has /dev/fb1 and nix-based image that doesn't and try inspecting files, kernel config, kernel cmdline and such, but not really sure where to look.

**To Reproduce**
Steps to reproduce the behavior:
1. Build sd-image for raspberry pi 3
2. Try adding pitft35-resistive device tree overlay either in .nix, or via files /boot
3. Add fbcon & dtparam from above

**Expected behavior**
/dev/fb1 exists, console shows up on the TFT board

**Additional context**
/dev/fb1 isn't being created, tried various combinations of NixPkgs versions, latest and default kernels, tried
```
  hardware.deviceTree = {
    enable = true;
    overlays = [
      "${pkgs.raspberrypifw}/share/raspberrypi/boot/overlays/pitft35-resistive.dtbo"
    ];
  };
```
also tried putting dtparam, dtoverlay to `boot.kernelParams`, to `boot.loader.raspberryPi.firmwareConfig`, tried true and false for `boot.loader.raspberryPi.uboot.enable`, tried applying https://github.com/NixOS/nixpkgs/pull/99378, tried putting dtbo to /boot manually, tried modprobe of various related modules, probably didn't cover all possible combinations, but either getting a bootable image without /dev/fb1 or non-bootable image (don't have an hdmi screen or serial console connected to check boot loader logs).

**Notify maintainers**
@sorki @flokli @samueldr 
Sorry if not tagging correct maintainers

Maintainer information:
device-tree, raspberrypi, sd-image

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111012
