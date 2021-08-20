From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r-modules: fix R packages
Date: Fri, 20 Aug 2021 14:46:42 +0000
Message-ID: <128735.rc693005174@nixpkgs.nixlore.dev>
In-Reply-To: <128735.patch.174c5e166e2e@nixpkgs.nixlore.dev>
References: <128735@nixpkgs.nixlore.dev> <128735.patch.174c5e166e2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128735#discussion_r693005174
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -338,12 +340,14 @@ let
> [...]
> +    terra = [ pkgs.gdal pkgs.proj pkgs.geos ];
>      showtext = [ pkgs.zlib pkgs.libpng pkgs.icu pkgs.freetype.dev ];
>      simplexreg = [ pkgs.gsl_1 ];
>      spate = [ pkgs.fftw.dev ];
>      ssanv = [ pkgs.proj ];
>      stsm = [ pkgs.gsl_1 ];
>      stringi = [ pkgs.icu.dev ];
> +    svglite = [ pkgs.libpng.dev ];

Seems to need a rebase:

```
error: attribute 'svglite' already defined at ./nixpkgs/pkgs/development/r-modules/default.nix:351:5

       at ./nixpkgs/pkgs/development/r-modules/default.nix:353:5:

          352|     survSNP = [ pkgs.gsl_1 ];
          353|     svglite = [ pkgs.libpng.dev ];
             |     ^
          354|     sysfonts = [ pkgs.zlib pkgs.libpng pkgs.freetype.dev ];
```

This happens because this was also fixed in #128602.
