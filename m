From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] iso-image: Fix GRUB graphical menu on AArch64
Date: Wed, 21 Apr 2021 01:14:10 +0000
Message-ID: <119974.rc617134735@nixpkgs.nixlore.dev>
In-Reply-To: <119974.patch.cb5c4fcd3c5d@nixpkgs.nixlore.dev>
References: <119974@nixpkgs.nixlore.dev> <119974.patch.cb5c4fcd3c5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119974#discussion_r617134735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -162,12 +162,14 @@ let
>    isolinuxCfg = concatStringsSep "\n"
>      ([ baseIsolinuxCfg ] ++ optional config.boot.loader.grub.memtest86.enable isolinuxMemtest86Entry);
>  
> +  refindBinary = if targetArch == "x64" || targetArch == "aa64" then "refind_${targetArch}.efi" else null;

Maybe we should just throw here in case targetArch is something else. null will surely not work, right?
