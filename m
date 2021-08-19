From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Thu, 19 Aug 2021 20:21:45 +0000
Message-ID: <106574.rc692457155@nixpkgs.nixlore.dev>
In-Reply-To: <106574.rc692446408@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev> <106574.rc692446408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#discussion_r692457155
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

Great catch!
