From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] iso-image: Fix issues with UEFI installer image
Date: Sat, 22 May 2021 23:32:35 +0000
Message-ID: <124076.rc637462708@nixpkgs.nixlore.dev>
In-Reply-To: <124076.rc637458789@nixpkgs.nixlore.dev>
References: <124076@nixpkgs.nixlore.dev> <124076.rc637458789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124076#discussion_r637462708
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -403,7 +421,9 @@ let
>        mkdir ./boot
>        cp -p "${config.boot.kernelPackages.kernel}/${config.system.boot.loader.kernelFile}" \
>          "${config.system.build.initialRamdisk}/${config.system.boot.loader.initrdFile}" ./boot/
> -      touch --date=@0 ./EFI ./boot
> +
> +      # Rewrite dates for everything in the FS
> +      find . -exec touch --date=@$DATE '{}' ';'

TBF a magic number is magic when used with neither name or a description :).

But yes, much preferable this way.
