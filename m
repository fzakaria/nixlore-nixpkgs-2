From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hidpi: scale X11 core cursor
Date: Fri, 13 Aug 2021 10:34:21 +0000
Message-ID: <133303.rc688414752@nixpkgs.nixlore.dev>
In-Reply-To: <133303@nixpkgs.nixlore.dev>
References: <133303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133303#discussion_r688414752
X-GitHub-Login: roberth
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

I don't think we should use an overlay, because overlays cause unintended consequences when they affect other use cases of a package.
You could override `fontcursormisc` at its use site in `nixos/modules/config/fonts/fonts.nix` instead.
