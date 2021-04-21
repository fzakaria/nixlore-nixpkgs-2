From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] iso-image: Fix GRUB graphical menu on AArch64
Date: Wed, 21 Apr 2021 01:14:40 +0000
Message-ID: <119974.rc617134863@nixpkgs.nixlore.dev>
In-Reply-To: <119974.patch.cb5c4fcd3c5d@nixpkgs.nixlore.dev>
References: <119974@nixpkgs.nixlore.dev> <119974.patch.cb5c4fcd3c5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119974#discussion_r617134863
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -186,7 +188,10 @@ let
>  
>      # Fonts can be loaded?
>      # (This font is assumed to always be provided as a fallback by NixOS)
> -    if loadfont (hd0)/EFI/boot/unicode.pf2; then
> +    if loadfont /EFI/boot/unicode.pf2; then
> +      set with_fonts=true
> +    fi
> +    if [ "\$textmode" != "true" -a "\$with_fonts" == "true" ]; then

You are sure we need to escape this in nix?
