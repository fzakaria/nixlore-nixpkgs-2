From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Fri, 20 Aug 2021 18:59:42 +0000
Message-ID: <106574.rc693158299@nixpkgs.nixlore.dev>
In-Reply-To: <106574.rc692446408@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev> <106574.rc692446408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#discussion_r693158299
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
> @@ -33,23 +33,28 @@ in
> [...]
> +    fileSystems."/boot" = if cfg.efi then {
>        device = "/dev/disk/by-label/ESP";
>        fsType = "vfat";
> -    };
> +    } else if cfg.zfs.enable then {
> +      device = "boot/boot";
> +      fsType = "zfs";
> +    } else {};

I'm remembering what is up here. Since it is SBBR it needs to be EFI, but EFI doesn't support ZFS as a boot target, meaning the boot disk needs to be fat32. I didn't use ZFS for the boot disk for ??? reasons initially. I'll replace the boot  disk which is currently zfs with a boot disk which is fat.
