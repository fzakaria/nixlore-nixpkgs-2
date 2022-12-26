From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/qemu-vm: refactor bootDisk using make-disk-image
Date: Mon, 26 Dec 2022 11:11:37 +0000
Message-ID: <207039.rc1057195851@nixpkgs.nixlore.dev>
In-Reply-To: <207039.patch.614b83a3285c@nixpkgs.nixlore.dev>
References: <207039@nixpkgs.nixlore.dev> <207039.patch.614b83a3285c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207039#discussion_r1057195851
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -361,10 +393,55 @@ in
> [...]
> +          lib.mdDoc ''
> +            The boot partition to be used to mount /boot filesystem.
> +            In legacy boots, this should be null.
> +            By default, in EFI boot, it is the first partition of the boot device.
> +          '';
> +      };
> +
> +    virtualisation.rootDevice =

this option may not be totally "finished"
