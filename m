From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] iso-image: Fix GRUB graphical menu on AArch64
Date: Wed, 21 Apr 2021 01:45:19 +0000
Message-ID: <119974.rc617144352@nixpkgs.nixlore.dev>
In-Reply-To: <119974.rc617134863@nixpkgs.nixlore.dev>
References: <119974@nixpkgs.nixlore.dev> <119974.rc617134863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119974#discussion_r617144352
X-GitHub-Login: samueldr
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

A side-note that, first, this is not shell script, but grub's almost posix shell script look-alike. In case it would be confusing. It is confusing and can be confusing :).

Yes, this is because of how it was implemented. This is in a bash heredoc (yes). Now is not the time to rewrite the whole iso-image derivation, but whew it sure gave me the envy to do so.
