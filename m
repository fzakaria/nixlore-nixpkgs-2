From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/qemu-vm: refactor bootDisk using make-disk-image
Date: Wed, 19 Apr 2023 23:36:41 +0000
Message-ID: <207039.rc1171944801@nixpkgs.nixlore.dev>
In-Reply-To: <207039.rc1171917581@nixpkgs.nixlore.dev>
References: <207039@nixpkgs.nixlore.dev> <207039.rc1171917581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207039#discussion_r1171944801
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -362,25 +324,48 @@ in
>            '';
>        };
>  
> -    virtualisation.bootDevice =
> +    virtualisation.bootLoaderDevice =

> rootDrive for the main drive of the system, e.g. /dev/vda (when booting on UEFI this contains the ESP and the rootfs, when booting in legacy mode this only really contains the rootfs)

The problem with this naming is that it ignores that you can have a root drive that's different from your bootloader drive and what really matters is either:

- you have a bootloader and you boot on the bootloader device/drive/disk, be it a boot partition (ESP) or the 512 sectors for MBR
- you don't have it and bootLoaderDevice is absolutely irrelevant to you

Naming it rootDrive seems to make it relevant when you don't have a bootloader.

But really, what we want in bootloaderless mode is a "rootfs", kernel and initrd. Therefore, rootDrive is irrelevant.
