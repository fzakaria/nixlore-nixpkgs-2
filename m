From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r-modules: fix R packages
Date: Mon, 23 Aug 2021 13:15:04 +0000
Message-ID: <128735.rc693960523@nixpkgs.nixlore.dev>
In-Reply-To: <128735.patch.174c5e166e2e@nixpkgs.nixlore.dev>
References: <128735@nixpkgs.nixlore.dev> <128735.patch.174c5e166e2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128735#discussion_r693960523
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -237,54 +237,56 @@ let
> [...]
>      JavaGD = [ pkgs.jdk ];
>      jpeg = [ pkgs.libjpeg.dev ];
>      jqr = [ pkgs.jq.dev ];
>      KFKSDS = [ pkgs.gsl_1 ];
>      kza = [ pkgs.fftw.dev ];
> -    lwgeom = [ pkgs.gdal pkgs.geos pkgs.proj ];
> +    lpsymphony = with pkgs; [ pkg-config gfortran gettext ];
> +    lwgeom = with pkgs; [pkgs.proj.dev proj pkg-config geos sqlite gdal ];

There's missing whitespace (after the `[`) here.
