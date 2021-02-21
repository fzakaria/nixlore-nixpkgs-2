From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: Add label plugin and a font to the initrd
Date: Sun, 21 Feb 2021 21:07:49 +0000
Message-ID: <99011.rc579866017@nixpkgs.nixlore.dev>
In-Reply-To: <99011.rc579860707@nixpkgs.nixlore.dev>
References: <99011@nixpkgs.nixlore.dev> <99011.rc579860707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99011#discussion_r579866017
X-GitHub-Login: andersk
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

The relevant font here is not a system default, but one [specified by the theme](https://github.com/KDE/breeze-plymouth/blob/v5.20.5/breeze/breeze.script.cmake#L20-L21).

Finding the default sans font is a simple matter of running `fc-match -f '%{file}' Sans` in an environment with the appropriate Fontconfig configuration. Or if we could somehow pull out the value `Noto Sans` from the selected Plymouth theme, we could run `fc-match -f '%{file}' 'Noto Sans'`. Unfortunately Plymouth themes are written in a custom scripting language and I don’t see a way to evaluate them except in Plymouth itself. We could maybe write some atrocious regex that works most of the time.
