From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: update desktop icon
Date: Sat, 14 Oct 2023 01:10:43 +0000
Message-ID: <260553.rc1359024000@nixpkgs.nixlore.dev>
In-Reply-To: <260553.rc1355925371@nixpkgs.nixlore.dev>
References: <260553@nixpkgs.nixlore.dev> <260553.rc1355925371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260553#discussion_r1359024000
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
> @@ -29,8 +29,8 @@ let
>    };
>  
>    icon = fetchurl {
> -    url = "https://obsidian.md/images/obsidian-logo-gradient.svg";
> -    hash = "sha256-EZsBuWyZ9zYJh0LDKfRAMTtnY70q6iLK/ggXlplDEoA=";
> +    url = "https://forum.obsidian.md/uploads/default/original/3X/9/f/9f1b5b46aed533f5386cf276ab2cdce48cbd2e25.png";
> +    hash = "sha256-GujZZXexbv7aYCzZ7uRvX1uhOQ7vU9+SaGc4ht0qzhI=";

For now, I've made a quick hard-coded example that creates the image from the original source. It might need some small adjustments here and there to make it perfect (:

### Code
```
# Create the shadowed image
convert input.png \( +clone -background "rgba(0,0,0,0.5)" -shadow 50x5+5+5 \) +swap -background none -layers merge +repage shadowed_image.png

# Create the rounded mask
convert -size 150x150 xc:none -fill "#232129" -draw "roundrectangle 0,0,150,150,35,35" mask.png 

# Overlay the rounded image with the shadow onto the colored background
convert -gravity center mask.png shadowed_image.png -composite -compose SrcIn rounded.png
```
### Flow

#### &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Input Image &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Output Image &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Original made by their generator
![input](https://github.com/NixOS/nixpkgs/assets/34864484/c3aa3840-63f2-431a-82ac-dc9f6fe2926d) &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ![rounded](https://github.com/NixOS/nixpkgs/assets/34864484/c30b2b3c-3d11-4885-8796-ac67a8a7e270) &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;  https://github.com/NixOS/nixpkgs/assets/34864484/64324ac0-b367-4a98-b506-7d845f5bf525
