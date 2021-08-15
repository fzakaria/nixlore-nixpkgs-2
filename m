From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hidpi: scale X11 core cursor
Date: Sun, 15 Aug 2021 08:49:29 +0000
Message-ID: <133303.rc689055281@nixpkgs.nixlore.dev>
In-Reply-To: <133303.rc688414752@nixpkgs.nixlore.dev>
References: <133303@nixpkgs.nixlore.dev> <133303.rc688414752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133303#discussion_r689055281
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/hidpi.nix b/nixos/modules/hardware/video/hidpi.nix
> @@ -11,6 +11,36 @@ with lib;
> [...]
>      boot.loader.systemd-boot.consoleMode = mkDefault "1";
>  
> +    # Use a scalable font for the X11 "core" cursor
> +    #
> +    # If not running a fancy desktop environment, the cursor is likely set to
> +    # the default `cursor.pcf` bitmap font. This is 17px wide, so it's very
> +    # small and almost invisible on 4K displays.
> +    nixpkgs.overlays = mkIf (config.services.xserver.dpi != null)

> It's possible. You can change pkgs.xorg.fontcursormisc in fonts.nix

Ah, you mean this:

> 
>    fonts.fonts = mkIf config.fonts.enableDefaultFonts
>      ([
>        pkgs.dejavu_fonts
>        pkgs.freefont_ttf
>        pkgs.gyre-fonts # TrueType substitutes for standard PostScript fonts
>        pkgs.liberation_ttf
>        pkgs.xorg.fontmiscmisc
>        **pkgs.xorg.fontcursormisc**
>        pkgs.unifont
>        pkgs.noto-fonts-emoji
>      ] ++ lib.optionals (config.nixpkgs.config.allowUnfree or false) [
>        # these are unfree, and will make usage with xserver fail
>        pkgs.xorg.fontbhlucidatypewriter100dpi
>        pkgs.xorg.fontbhlucidatypewriter75dpi
>        pkgs.xorg.fontbh100dpi
>      ]);

Ok, this work but I'll have to move the `enableDefaultFonts` gate, somehow.
What happens is that when fontcursormisc is not installed, the xorg-server somehow manages to find it anyway and it would ignore the patched package inserted here.
I should put it behind a `services.xserver.enable` gate, or maybe unconditionally install it.
