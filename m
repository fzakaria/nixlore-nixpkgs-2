From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Raspberry Pi 3 does not boot with latest kernel from 21.05
Date: Mon, 25 Oct 2021 12:10:29 +0000
Message-ID: <142848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142848
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I was following the instructions from [here](https://nixos.wiki/wiki/NixOS_on_ARM#Getting_the_installer) and downloaded an image for aarch64 following the "21.05 (Latest kernel)" link (https://hydra.nixos.org/job/nixos/release-21.05/nixos.sd_image_new_kernel.aarch64-linux)

Writing that image onto a SD card and trying to boot did show this:

```
Error: Did not find a cmdline Flattened Device Tree
libfdt fdt_check_header(): FDT_ERR_BADMAGIC
```

Also reported here by somebody else: https://superuser.com/questions/1680214/rpi4-nixos-wont-boot-error-did-not-find-a-cmdline-flattened-device-tree

Following the answer from this post https://superuser.com/a/1681190/916837 and using the image build with kernel 5.10 instead made it successfully boot.

This is on a Raspberry Pi 3 Model B.

### Steps To Reproduce
Steps to reproduce the behavior:
1. download https://hydra.nixos.org/build/156164445/download/1/nixos-sd-image-21.05.3801.83667ff60a8-aarch64-linux.img.zst
2. write image to SD card: `zstdcat nixos-sd-image-21.05.3801.83667ff60a8-aarch64-linux.img.zst | sudo dd of=/dev/mmcblk0 bs=1M`
3. insert SD card into the Pi and try to boot

### Expected behavior

Successfully boot from the SD card.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142848
