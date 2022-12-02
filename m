From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal: fix build on darwin
Date: Fri, 02 Dec 2022 11:10:55 +0000
Message-ID: <204003.rc1038037319@nixpkgs.nixlore.dev>
In-Reply-To: <204003.rc1037783690@nixpkgs.nixlore.dev>
References: <204003@nixpkgs.nixlore.dev> <204003.rc1037783690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204003#discussion_r1038037319
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/fractal/default.nix b/pkgs/applications/networking/instant-messengers/fractal/default.nix
> @@ -92,6 +92,10 @@ stdenv.mkDerivation rec {
>      patchShebangs scripts/meson_post_install.py scripts/test.sh
>    '';
>  
> +  preConfigure = ''
> +    export GETTEXT_DIR="${gettext}/lib"

Setting `GETTEXT_DIR` to `${gettext}` now.
