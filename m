From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-squashfs,make-iso9660-image: use `__structuredAttrs`
Date: Wed, 10 May 2023 09:58:59 +0000
Message-ID: <214373.rc1189668916@nixpkgs.nixlore.dev>
In-Reply-To: <214373.rc1189243522@nixpkgs.nixlore.dev>
References: <214373@nixpkgs.nixlore.dev> <214373.rc1189243522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214373#discussion_r1189668916
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-iso9660-image.nix b/nixos/lib/make-iso9660-image.nix
> @@ -47,16 +47,18 @@ assert usbBootable -> isohybridMbrImage != "";
> [...]
> +
> +  buildCommand = builtins.readFile ./make-iso9660-image.sh;
>    nativeBuildInputs = [ xorriso syslinux zstd libossp_uuid ];
>  
> -  inherit isoName bootable bootImage compressImage volumeID efiBootImage efiBootable isohybridMbrImage usbBootable;
> +  env = {
> +    inherit isoName bootable bootImage compressImage volumeID efiBootImage efiBootable isohybridMbrImage usbBootable;
> +  };

Can't remember why I thought that was needed.
