From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/no-x-libs: add more replacements
Date: Sun, 25 Dec 2022 16:53:56 +0000
Message-ID: <204287.rc1056977076@nixpkgs.nixlore.dev>
In-Reply-To: <204287.patch.9a34bb217efa@nixpkgs.nixlore.dev>
References: <204287@nixpkgs.nixlore.dev> <204287.patch.9a34bb217efa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204287#discussion_r1056977076
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/no-x-libs.nix b/nixos/modules/config/no-x-libs.nix
> @@ -45,9 +49,13 @@ with lib;
> [...]
>        networkmanager-vpnc = super.networkmanager-vpnc.override { withGnome = false; };
> +      pango = super.pango.override { x11Support = false; };
>        pinentry = super.pinentry.override { enabledFlavors = [ "curses" "tty" "emacs" ]; withLibsecret = false; };
>        qemu = super.qemu.override { gtkSupport = false; spiceSupport = false; sdlSupport = false; };
>        qrencode = super.qrencode.overrideAttrs (_: { doCheck = false; });
> +      stoken = super.stoken.override { withGTK3 = false; };
> +      # translateManpages -> perlPackages.po4a -> texlive-combined-basic -> texlive-core-big -> libX11
> +      util-linux = super.util-linux.override { translateManpages = false; };

`po4a` is only a build-time dependency. Is an override for this really needed?
