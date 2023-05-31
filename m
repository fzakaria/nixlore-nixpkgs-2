From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grass: 8.2.0 -> 8.2.1 and fix build failure
Date: Wed, 31 May 2023 09:24:36 +0000
Message-ID: <235043.rc1211359352@nixpkgs.nixlore.dev>
In-Reply-To: <235043.patch.6897f813ea82@nixpkgs.nixlore.dev>
References: <235043@nixpkgs.nixlore.dev> <235043.patch.6897f813ea82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235043#discussion_r1211359352
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
> @@ -6,24 +6,33 @@
> [...]
>      pkg-config bison flex makeWrapper wrapGAppsHook
> -    gdal geos libmysqlclient netcdf pdal
> +    gdal # for `gdal-config`
> +    geos # for `geos-config`
> +    netcdf # for `nc-config`
> +    libmysqlclient # for `mysql_config`
> +    pdal # for `pdal-config`; remove with next version, see https://github.com/NixOS/nixpkgs/pull/215960#issuecomment-1568854089
>    ] ++ (with python3Packages; [ python-dateutil numpy wxPython_4_2 ]);

Changes in `nativeBuildInputs` look ok, the only thing I suggest to change is comment on `pdal` line. I suggest to point it directly to the [GRASS PR](https://github.com/OSGeo/grass/pull/2851) where they made change from `pdal-config` to `pkg-config`.
