From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r-modules: fix R packages
Date: Fri, 20 Aug 2021 11:19:13 +0000
Message-ID: <128735.rc692868722@nixpkgs.nixlore.dev>
In-Reply-To: <128735.patch.174c5e166e2e@nixpkgs.nixlore.dev>
References: <128735@nixpkgs.nixlore.dev> <128735.patch.174c5e166e2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128735#discussion_r692868722
X-GitHub-Login: SuperSandro2000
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

```suggestion
    lpsymphony = with pkgs; [ pkg-config gfortran gettext ];
    lwgeom = with pkgs; [ proj.dev proj pkg-config geos sqlite gdal ];
```
