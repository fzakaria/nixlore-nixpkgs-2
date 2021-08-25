From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hidpi: scale X11 core cursor
Date: Wed, 25 Aug 2021 11:41:35 +0000
Message-ID: <133303.rc695669336@nixpkgs.nixlore.dev>
In-Reply-To: <133303.rc695494853@nixpkgs.nixlore.dev>
References: <133303@nixpkgs.nixlore.dev> <133303.rc695494853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133303#discussion_r695669336
X-GitHub-Login: roberth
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

Same. Also, gnome applies its own cursor config anyway.
The Nix code looks ok and I think we can trust @rnhmjoj's testing.
