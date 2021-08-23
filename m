From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r-modules: fix R packages
Date: Mon, 23 Aug 2021 04:07:55 +0000
Message-ID: <128735.rc693638702@nixpkgs.nixlore.dev>
In-Reply-To: <128735.rc692868722@nixpkgs.nixlore.dev>
References: <128735@nixpkgs.nixlore.dev> <128735.rc692868722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128735#discussion_r693638702
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -275,7 +276,8 @@ let
>      jqr = [ pkgs.jq.dev ];
>      KFKSDS = [ pkgs.gsl_1 ];
>      kza = [ pkgs.fftw.dev ];
> -    lwgeom = [ pkgs.gdal pkgs.geos pkgs.proj ];
> +    lpsymphony = [ pkgs.pkgconfig pkgs.gfortran pkgs.gettext ];
> +    lwgeom = [pkgs.proj.dev pkgs.proj pkgs.pkg-config pkgs.geos pkgs.sqlite pkgs.gdal ];

I have fixed the repeated `pkgs.` everywhere it came up in `r-modules/default.nix`
