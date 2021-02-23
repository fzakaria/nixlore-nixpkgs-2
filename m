From: "LucaFulchir" <LucaFulchir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Raspberry pi4B: can't boot on usb+gpt with 4TB drive (all ok on 8G usbkey)
Date: Tue, 23 Feb 2021 18:44:50 +0000
Message-ID: <114157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114157
X-GitHub-Login: LucaFulchir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Description**

On an rpi4 I broke 2 microsd due to (probably) too many writes.  
I decided to go all usb and to try to make it a nas+other things, on it, so I have 2x4TB drives on usb3.

rpi4 has added support for usb boot on September, I have updated the eeprom and I can boot from a usb stick easily by flashing the latest successful unstable nixos build on hydra. No problems there apparently.

I can create a USB key (8Gb) with GPT and copy the installation media partitions there. It boots correctly.  
I can not do the exact same steps on a 4TB disk, I get a lot of "gpt partition table header signature is wrong" and after a while of waiting for network boot I get sent to a u-boot prompt

I don't want to use MBR on the 4TB drives, since I would lose half the total space.

**To Reproduce**

* get a 4TB drive (probably anything over 2TB?)
* create empty GPT (I used `gdisk` from the latest nix hydra image)
* create 2 partitions, first 3G type `ef00`, second full free space type `8300`
* `mkfs.vfat -F 32 -n NIXOS_BOOT ` on the first partition, copy there the contents of the first partition of the latest working hydra image ( just a dump is probably the same)
* dump the second partition of the hydra image on the second partition on the drive

**Expected behavior**

Boots normally with a 8GB USB key, does not load the kernel on a 4TB drive


**Additional Info**

The errors "gpt partition table header signature is wrong" only appear on the nixos boot on the 4TB drive, so it might be a problem of the `u-boot` version.  
Maybe the hydra image is using u-boot 32 bits and it can't handle disks bigger than 2TB? I don't know how to verify that.
I don't know how to debug/patch/update u-boot, suggestions?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114157
