From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Formally deprecate `boot.loader.raspberryPi`
Date: Mon, 16 Oct 2023 18:50:23 +0000
Message-ID: <241534.c1765090386@nixpkgs.nixlore.dev>
In-Reply-To: <241534@nixpkgs.nixlore.dev>
References: <241534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241534#issuecomment-1765090386
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On rPi, the actual bootloader is located on the first SD card partition. `generic-extlinux` only generates `/boot/extlinux/extlinux.conf` which is loaded by bootloader on `/dev/mmcblk0p1` that is typically not mounted and even if it was we don't have an update mechanism for its contents (i.e. no automatic updates of `/boot/firmware`).

I'm not sure I understand this correctly, but it might be misleading.

 - `generic-extlinux` will generate the `extlinux/extlinux.conf` file on whichever filesystem `/boot` comes from. It does not care about the partition.
 - U-Boot, the platform firmware installed in the first partition for Raspberry Pi, does not care about the partition outright, as long as it's marked "bootable", either the (legacy) MBR flag, or marked as the ESP, it will load `[/boot]/extlinux/extlinux.conf` from the filesystem.

We have mechanisms to update `/boot/extlinux/extlinux.conf`.

The first partition *shouldn't be mounted ever*, unless you want to manually edit `config.txt` to change options, but even then it's a rare one-off for people who know they have to.

The migrations step will be varied from situation to situation due to the myriad ways to setup a system.

* * *

Looking at your `lsblk` output, you have an unsupported layout from the olden times, or a custom made install.

If you want to have the rootfs on a filesystem unsupported by U-Boot, you will need to at least have a `/boot` partition with a filesystem supported by U-Boot (FAT is okay, ext4 preferred if not doing "by-the-spec" UEFI boot).
