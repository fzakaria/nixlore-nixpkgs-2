From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Wed, 13 Apr 2022 02:32:06 +0000
Message-ID: <161788.c1097488768@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1097488768
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Does it even make sense to offer install of GRUB on a GPT disk (with EFI bootloader) and the other way?

I thought having grub as default would make it easier for people who are dual booting, as well as have a consistent experience across EFI and BIOS installations.

> * MBR Disk with NixOS Install. Booted Installer with EFI and installed "alongside". Failed because "/boot/efi doesn't look like an EFI partition" (http://termbin.com/b6n6x)

What partitions did calamares select for installations? From the looks of it no partition was selected as an EFI partition. Also if you run `sudo calamares -d` instead of the default autostart window more debugging output is logged. It probably should all be put into log when it fails, but that's an upstream issue.

> * MBR Disk. Booted Installer with EFI and "Erase disk" option. Failed because it was not able to create FAT32 partition. (http://termbin.com/5hg8w) The partition is actually there afterwards, maybe that's the issue you fixed after the image was created?

Seems similar to what I encountered before patching `kpmcore` for `dosfstools` 4.2, however the ISOs should be updated with that patch, I'll check in a minute.

> * When restarting the Installer program, "Erase disk" partitioning option is not available

I've had this happen to me when an installation fails, the intaller panics and does not unmount the partitions, however according to the source code, the `unmount` module does have the emergency tag, so not sure why it's skipping, logs with `sudo calamares -d` might shed some light, I'll check and see.
