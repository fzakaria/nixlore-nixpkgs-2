From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Improvements to qgis and grass packaging, introduce qgis-ltr derivation
Date: Thu, 16 Dec 2021 14:05:36 +0000
Message-ID: <150286.rc770567327@nixpkgs.nixlore.dev>
In-Reply-To: <150286.patch.5c7230dae32b@nixpkgs.nixlore.dev>
References: <150286@nixpkgs.nixlore.dev> <150286.patch.5c7230dae32b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150286#discussion_r770567327
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
> @@ -1,24 +1,25 @@
> [...]
> -  buildInputs = [ flex bison zlib proj gdal libtiff libpng fftw sqlite cairo proj
> -  readline ffmpeg_3 makeWrapper wxGTK30 netcdf geos postgresql libmysqlclient blas
> -  libLAS proj-datumgrid ]
> -    ++ (with python2Packages; [ python python-dateutil wxPython30 numpy ]);
> +  buildInputs = [ flex bison zlib proj gdal libtiff libpng fftw sqlite cairo
> +  readline ffmpeg makeWrapper wxGTK30 netcdf geos postgresql libmysqlclient blas
> +  libLAS proj-datumgrid zstd pdal wrapGAppsHook ]
> +    ++ (with python3Packages; [ python python-dateutil wxPython_4_1 numpy ]);

Can `wxPython_4_1` either be switched to `wxPython_4_0` or put with logic similar to this:
```
    ++ (with python3Packages; [ python python-dateutil numpy ] ++
                              lib.optional stdenv.isDarwin wxPython_4_0 ++
                              lib.optional stdenv.isLinux wxPython_4_1);
```

For reasons not entirely clear to me with #150908, `wxGTK30` builds on darwin x86, but `wxGTK31` fails with the error that `--enable-universal-binaries` (found [here](https://github.com/NixOS/nixpkgs/blob/c81e01e9b9ce248cfd15d28926fd286efe2374f4/pkgs/development/libraries/wxwidgets/3.1/default.nix#L90)) isn't a valid option. I don't totally understand why, since it also exists in [3.0](https://github.com/NixOS/nixpkgs/blob/c81e01e9b9ce248cfd15d28926fd286efe2374f4/pkgs/development/libraries/wxwidgets/3.0/default.nix#L57).
