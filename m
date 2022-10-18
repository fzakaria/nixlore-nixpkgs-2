From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Tue, 18 Oct 2022 17:40:42 +0000
Message-ID: <191665.rc998532474@nixpkgs.nixlore.dev>
In-Reply-To: <191665@nixpkgs.nixlore.dev>
References: <191665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191665#discussion_r998532474
X-GitHub-Login: SuperSandro2000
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

Not sure what the plans are to yet out grub without 2.
