From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hidpi: scale X11 core cursor
Date: Wed, 25 Aug 2021 08:48:56 +0000
Message-ID: <133303.rc695542280@nixpkgs.nixlore.dev>
In-Reply-To: <133303.rc695494853@nixpkgs.nixlore.dev>
References: <133303@nixpkgs.nixlore.dev> <133303.rc695494853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133303#discussion_r695542280
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fonts.nix b/nixos/modules/config/fonts/fonts.nix
> @@ -2,6 +2,52 @@
> [...]
> +  # the default `cursor.pcf` bitmap font. This is 17px wide, so it's very
> +  # small and almost invisible on 4K displays.
> +  fontcursormisc_hidpi = pkgs.xorg.fontcursormisc.overrideAttrs (old:
> +    let
> +      # The scaling constant is 230/96: the scalable `left_ptr` glyph at
> +      # about 23 points is rendered as 17px, on a 96dpi display.
> +      # Note: the XLFD font size is in decipoints.
> +      size = 2.39583 * config.services.xserver.dpi;

Yeah, unfortunately (stable?) Nix is lacking a rounding function, so I have to do this ugly string conversion.
