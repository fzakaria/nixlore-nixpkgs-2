From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Sat, 26 Nov 2022 23:06:50 +0000
Message-ID: <191665.rc1032842409@nixpkgs.nixlore.dev>
In-Reply-To: <191665.rc998532474@nixpkgs.nixlore.dev>
References: <191665@nixpkgs.nixlore.dev> <191665.rc998532474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191665#discussion_r1032842409
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -405,7 +477,17 @@ let format' = format; in let
> [...]
> +        # Use this option to create a symlink from vda to any arbitrary device you want.
> +        ${optionalString (config.boot.loader.grub.device != "/dev/vda") ''
> +            ln -s /dev/vda ${config.boot.loader.grub.device}
> +        ''}
> +        # TODO: needed?
> +        # For GRUB 0.97 compatibility
> +        mkdir -p /mnt/boot/grub
> +        echo '(hd0) /dev/vda' > /mnt/boot/grub/device.map

I think we are safe to remove it, but wanted to get some opinions on this. No one complained for some time now, I guess this can be removed and we can revert if it breaks boot for someone.
