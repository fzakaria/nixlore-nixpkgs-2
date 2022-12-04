From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/no-x-libs: add more replacements
Date: Sun, 04 Dec 2022 09:19:34 +0000
Message-ID: <204287.rc1038935763@nixpkgs.nixlore.dev>
In-Reply-To: <204287.patch.9a34bb217efa@nixpkgs.nixlore.dev>
References: <204287@nixpkgs.nixlore.dev> <204287.patch.9a34bb217efa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204287#discussion_r1038935763
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/no-x-libs.nix b/nixos/modules/config/no-x-libs.nix
> @@ -42,6 +42,14 @@ with lib;
>        networkmanager-sstp = super.networkmanager-vpnc.override { withGnome = false; };
>        networkmanager-vpnc = super.networkmanager-vpnc.override { withGnome = false; };
>        qemu = super.qemu.override { gtkSupport = false; spiceSupport = false; sdlSupport = false; };
> +      stoken = super.stoken.override { withGTK3 = false; };
> +      # translateManpages -> perlPackages.po4a -> texlive-combined-basic -> texlive-core-big -> libX11
> +      util-linux = super.util-linux.override { translateManpages = false; };
> +      # dep of graphviz, libXpm is optional for Xpm support
> +      gd = super.gd.override { libXpm = null; };

Can we please add an option instead of overwriting packages to null? This would for example break if we access libXpm.version.
