From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimx: refactor
Date: Fri, 19 Nov 2021 14:42:02 +0000
Message-ID: <145391.rc753250274@nixpkgs.nixlore.dev>
In-Reply-To: <145391.patch.852a72a70b0e@nixpkgs.nixlore.dev>
References: <145391@nixpkgs.nixlore.dev> <145391.patch.852a72a70b0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145391#discussion_r753250274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gimx/default.nix b/pkgs/games/gimx/default.nix
> @@ -21,15 +21,21 @@ in stdenv.mkDerivation rec {
> [...]
>      curl libusb1 bluez libxml2 ncurses5 libmhash
>      xorg.libX11 xorg.libXi xorg.libXext
>    ];
>  
> -  patches = [ ./env.patch ];
> -  prePatch = (if gimxAuth == "afterglow" then (import ./variant.nix).afterglow
> -              else "");
> +  prePatch = lib.optionals gimxPDP ''

This should be postPatch to not break any patches which modify similar lines.
