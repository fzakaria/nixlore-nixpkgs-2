From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: make graphical grub configurable
Date: Wed, 28 Jun 2023 13:36:53 +0000
Message-ID: <239393.rc1245224691@nixpkgs.nixlore.dev>
In-Reply-To: <239393.patch.363c846d7789@nixpkgs.nixlore.dev>
References: <239393@nixpkgs.nixlore.dev> <239393.patch.363c846d7789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239393#discussion_r1245224691
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -283,7 +283,7 @@ let
>      cat <<EOF > $out/EFI/boot/grub.cfg
> 
>      set with_fonts=false
> -    set textmode=false
> +    ${if config.isoImage.graphicalGrub then "set textmode=false" else "set textmode=true"}

```suggestion
    set textmode=${boolToString !config.isoImage.graphicalGrub}
```
