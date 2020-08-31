From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fontdir: Consider scalable fonts in index fonts.dir
Date: Mon, 31 Aug 2020 16:53:27 +0000
Message-ID: <96697.rc480258668@nixpkgs.nixlore.dev>
In-Reply-To: <96697.patch.52f028f2d9f3@nixpkgs.nixlore.dev>
References: <96697@nixpkgs.nixlore.dev> <96697.patch.52f028f2d9f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96697#discussion_r480258668
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontdir.nix b/nixos/modules/config/fonts/fontdir.nix
> @@ -5,14 +5,16 @@ with lib;
> [...]
>  
>    x11Fonts = pkgs.runCommand "X11-fonts" { preferLocalBuild = true; } ''
> +    font_formats=('ttf' 'otf' 'pcf' 'pfa' 'pfb' 'bdf')
>      mkdir -p "$out/share/X11-fonts"
> -    find ${toString config.fonts.fonts} \
> -      \( -name fonts.dir -o -name '*.ttf' -o -name '*.otf' \) \
> -      -exec ln -sf -t "$out/share/X11-fonts" '{}' \;
> +    for fmt in "''${font_formats[@]}"; do

I think you should be able to use `-regex` to avoid calling `find` multiple times and the `-o`.
