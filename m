From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hidpi: scale X11 core cursor
Date: Fri, 13 Aug 2021 11:59:45 +0000
Message-ID: <133303.rc688459016@nixpkgs.nixlore.dev>
In-Reply-To: <133303.rc688414752@nixpkgs.nixlore.dev>
References: <133303@nixpkgs.nixlore.dev> <133303.rc688414752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133303#discussion_r688459016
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

> when they affect other use cases of a package

I'm not sure what could be other use cases of this package. It literally does one thing: provide the default cursor used by xorg-server.

> You could override fontcursormisc at its use site in nixos/modules/config/fonts/fonts.nix instead.

I would like to keep this tied to `hardware.video.hidpi.enable`, because the bitmap version looks better than the scaled one on a normal 96dpi dispay. I don't think it's possible to do this without an overlay.
