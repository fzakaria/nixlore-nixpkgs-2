From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hidpi: scale X11 core cursor
Date: Fri, 13 Aug 2021 12:19:40 +0000
Message-ID: <133303.rc688469745@nixpkgs.nixlore.dev>
In-Reply-To: <133303.rc688414752@nixpkgs.nixlore.dev>
References: <133303@nixpkgs.nixlore.dev> <133303.rc688414752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133303#discussion_r688469745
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

Xquartz and xdummy also use it. It might not cause an issue because those are used independently of NixOS, presumably. Nonetheless, let's keep the code simple.

> I would like to keep this tied to `hardware.video.hidpi.enable` [...] I don't think it's possible to do this without an overlay.

It's possible. You can change `pkgs.xorg.fontcursormisc` in `fonts.nix` to include the override and make it optional based on `config.hardware.video.hidpi.enable`.

You can read from options declared by other modules. It doesn't happen that frequently because usually it isn't necessary, but it's a valid thing to do here as `hidpi.enable` is a cross-cutting concern. Alternatively, you could introduce a new option in the `fonts.nix` module, to be configured by `hidpi.nix`.
