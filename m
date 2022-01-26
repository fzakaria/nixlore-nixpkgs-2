From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grass: fix build on darwin
Date: Wed, 26 Jan 2022 12:34:35 +0000
Message-ID: <156828.rc792591730@nixpkgs.nixlore.dev>
In-Reply-To: <156828.patch.8b1103b60ebb@nixpkgs.nixlore.dev>
References: <156828@nixpkgs.nixlore.dev> <156828.patch.8b1103b60ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156828#discussion_r792591730
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
> @@ -16,10 +16,14 @@ stdenv.mkDerivation rec {
> [...]
> +  buildInputs = [ flex bison zlib proj gdal libtiff libpng fftw sqlite
> +  readline ffmpeg makeWrapper netcdf geos postgresql libmysqlclient blas
> +  libLAS proj-datumgrid zstd wrapGAppsHook ]
> +    ++ lib.optionals stdenv.isLinux [ cairo pdal wxGTK30 ]
> +    ++ lib.optional stdenv.isDarwin wxmac
> +    ++ (with python3Packages; [ python python-dateutil numpy ] ++
> +                              lib.optional stdenv.isDarwin wxPython_4_0 ++
> +                              lib.optional stdenv.isLinux wxPython_4_1);

```suggestion
    ++ (with python3Packages; [ python python-dateutil numpy ]
      ++ lib.optional stdenv.isDarwin wxPython_4_0
      ++ lib.optional stdenv.isLinux wxPython_4_1);
```
that should be way easier to read
