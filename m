From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: Add label plugin and a font to the initrd
Date: Sun, 21 Feb 2021 20:27:19 +0000
Message-ID: <99011.rc579860707@nixpkgs.nixlore.dev>
In-Reply-To: <99011.patch.9d21f1dfabe0@nixpkgs.nixlore.dev>
References: <99011@nixpkgs.nixlore.dev> <99011.patch.9d21f1dfabe0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99011#discussion_r579860707
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -38,6 +38,14 @@ in
>  
>        enable = mkEnableOption "Plymouth boot splash screen";
>  
> +      font = mkOption {
> +        default = "${pkgs.dejavu_fonts.minimal}/share/fonts/truetype/DejaVuSans.ttf";

it would be nice to be able to figure what font is the default sans font for a system. this is just a comment and not a suggestion, but I feel it would be pretty boring to do this with `passthru` listing all the paths to a font within a package, and making a `fonts.fonts.primaryFont`, and fonts having `$variant.path` attr.
