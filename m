From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] iso-image: Fix GRUB graphical menu on AArch64
Date: Sat, 01 May 2021 21:59:28 +0000
Message-ID: <119974.rc624571706@nixpkgs.nixlore.dev>
In-Reply-To: <119974.patch.cb5c4fcd3c5d@nixpkgs.nixlore.dev>
References: <119974@nixpkgs.nixlore.dev> <119974.patch.cb5c4fcd3c5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119974#discussion_r624571706
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -162,12 +162,14 @@ let
> [...]
>      ([ baseIsolinuxCfg ] ++ optional config.boot.loader.grub.memtest86.enable isolinuxMemtest86Entry);
>  
> +  refindBinary = if targetArch == "x64" || targetArch == "aa64" then "refind_${targetArch}.efi" else null;
> +
>    # Setup instructions for rEFInd.
>    refind =
> -    if targetArch == "x64" then
> +    if targetArch != null then

```suggestion
    if refindBinary != null then
```
