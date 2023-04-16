From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/qemu-vm: refactor bootDisk using make-disk-image
Date: Sun, 16 Apr 2023 17:21:16 +0000
Message-ID: <207039.rc1167979853@nixpkgs.nixlore.dev>
In-Reply-To: <207039.rc1167934150@nixpkgs.nixlore.dev>
References: <207039@nixpkgs.nixlore.dev> <207039.rc1167934150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207039#discussion_r1167979853
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -365,22 +326,45 @@ in
> [...]
>          example = "/dev/vda";
>          description =
>            lib.mdDoc ''
> -            The disk to be used for the root filesystem.
> +            The disk to be used for the boot filesystem.
> +            By default, it is the same disk as the root filesystem.
> +          '';
> +        };

`bootLoaderDevice` sounds good because it's really a "bootloader device" and lead to probably do a refactor `useBootLoader` -> `bootloader.{enable,device,enableEFI}`, etc. Thank you!
