From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/iso-image: Use fixed-order mcopy instead of file globbing
Date: Fri, 14 May 2021 17:34:19 +0000
Message-ID: <119657.rc632687939@nixpkgs.nixlore.dev>
In-Reply-To: <119657.patch.657e924ad853@nixpkgs.nixlore.dev>
References: <119657@nixpkgs.nixlore.dev> <119657.patch.657e924ad853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119657#discussion_r632687939
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -415,7 +415,26 @@ let
>        echo "Image size: $image_size"
>        truncate --size=$image_size "$out"
>        faketime "2000-01-01 00:00:00" mkfs.vfat -i 12345678 -n EFIBOOT "$out"
> -      mcopy -psvm -i "$out" ./EFI ./boot ::
> +
> +      # Force a fixed order in mcopy for better determinism, and avoid file globbing
> +      for d in $(find EFI -type d | sort); do
> +        ${pkgs.libfaketime}/bin/faketime "2000-01-01 00:00:00" ${pkgs.mtools}/bin/mmd \

Use just `faketime` and `mmd`, they are already in `PATH`
