From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: fetch source code from GitHub
Date: Wed, 13 Dec 2023 12:04:59 +0000
Message-ID: <255970.c1853794126@nixpkgs.nixlore.dev>
In-Reply-To: <255970@nixpkgs.nixlore.dev>
References: <255970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255970#issuecomment-1853794126
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The standard option is [`passthru.updateScript`](https://nixos.org/manual/nixpkgs/stable/#var-passthru-updateScript). You can easily use `pkgs.directoryListingUpdater` for this.

Thanks, I didn't know about this.
 
> But in the end, the acceptability of GitHub-generated tarballs by upstream is what matters. I have encountered several projects that did not want to support packages built from anything other than the official tarballs but, if GEOS team does not mind, using GitHub generated tarballs will be fine as well.

I think the main purpose of OSGeo Download server is just to collect and preserve all main geospatial software tarballs. And even now, we don't fetch all geospatial packages from there - for example [GDAL](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/gdal/default.nix) or [PROJ](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/proj/default.nix) which are core geo libs are downloaded from GitHub.

Actually, there are only few geo packages using `download.osgeo.org`

```
git grep "download.osgeo"
pkgs/development/libraries/geos/3.9.nix:    url = "https://download.osgeo.org/geos/${finalAttrs.pname}-${finalAttrs.version}.tar.bz2";
pkgs/development/libraries/geos/default.nix:    url = "https://download.osgeo.org/geos/${finalAttrs.pname}-${finalAttrs.version}.tar.bz2";
pkgs/development/libraries/libLAS/default.nix:    url = "https://download.osgeo.org/liblas/libLAS-${version}.tar.bz2";
pkgs/development/libraries/shapelib/default.nix:    url = "https://download.osgeo.org/shapelib/shapelib-${version}.tar.gz";
pkgs/servers/sql/postgresql/ext/postgis.nix:    url = "https://download.osgeo.org/postgis/source/postgis-${version}.tar.gz";
```
