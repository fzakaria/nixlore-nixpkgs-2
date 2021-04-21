From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] iso-image: Fix GRUB graphical menu on AArch64
Date: Wed, 21 Apr 2021 01:43:37 +0000
Message-ID: <119974.rc617143906@nixpkgs.nixlore.dev>
In-Reply-To: <119974.rc617134735@nixpkgs.nixlore.dev>
References: <119974@nixpkgs.nixlore.dev> <119974.rc617134735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119974#discussion_r617143906
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -162,12 +162,14 @@ let
>    isolinuxCfg = concatStringsSep "\n"
>      ([ baseIsolinuxCfg ] ++ optional config.boot.loader.grub.memtest86.enable isolinuxMemtest86Entry);
>  
> +  refindBinary = if targetArch == "x64" || targetArch == "aa64" then "refind_${targetArch}.efi" else null;

It will work, we're simply not adding rEFInd if build for e.g. armv7l. That's already what it did, but worse, previously. It wouldn't add the rEFInd binary for AArch64, but would keep the x86 menu entry! But now [the entry is conditionally added](https://github.com/NixOS/nixpkgs/pull/119974/files#diff-e186a0456ad12fb08934e1b389e11b294c34309fb256354358c4a10e1b84d2cbR363).
