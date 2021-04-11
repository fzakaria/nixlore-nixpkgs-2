From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] proj: 6.3.1 -> 7.2.1 and related updates
Date: Sun, 11 Apr 2021 18:39:31 +0000
Message-ID: <119168.c817353180@nixpkgs.nixlore.dev>
In-Reply-To: <119168@nixpkgs.nixlore.dev>
References: <119168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119168#issuecomment-817353180
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119168` at 3ce20d34 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- grass
- openspace
- python38Packages.geopandas
- python38Packages.osmnx
- python39Packages.basemap
- python39Packages.geopandas
- python39Packages.osmnx

  31 packages skipped due to time constraints:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cloudcompare
- gplates
- libLAS
- mapnik
- merkaartor
- mysql-workbench
- openorienteering-mapper
- osm2pgsql
- osm2xmap
- ...

  25 packages built successfully:

- gdal (python38Packages.gdal)
- gdal_2
- gmt
- libgeotiff
- libspatialite
- mapproxy
- octavePackages.octproj
- proj
- python38Packages.basemap
- python38Packages.cartopy
- python38Packages.fiona
- python38Packages.labelbox
- python38Packages.owslib
- python38Packages.pygmt
- python38Packages.pyproj
- python38Packages.rasterio
- python39Packages.fiona
- python39Packages.labelbox
- python39Packages.owslib
- python39Packages.pygmt
- python39Packages.pyproj
- python39Packages.rasterio
- readosm
- udig
- valhalla

  4 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/basemap/default.nix:40:0:
```
   |
40 |     description = "Plot data on map projections with matplotlib";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/basemap/default.nix:46:5:
```
   |
46 |     license = with licenses; [ mit gpl2 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/cartopy/default.nix:56:5:
```
   |
56 |     license = licenses.lgpl3;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/basemap/default.nix:38:3:
```
   |
38 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 119168` at 3ce20d34 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- grass
- openspace
- python38Packages.geopandas
- python38Packages.osmnx
- python38Packages.pygmt
- python39Packages.basemap
- python39Packages.geopandas
- python39Packages.osmnx
- python39Packages.pygmt
- qlandkartegt

  3 packages failed to build:

- python38Packages.cartopy <https://gist.github.com/4e712f120c6eb3c619d90042353475f9>
- python38Packages.fiona <https://gist.github.com/8344bc03091d7302f4c2ab18587c6bbd>
- python39Packages.fiona <https://gist.github.com/a1a6b62bc1f85689a577112c025cb919>

  26 packages skipped due to time constraints:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cloudcompare
- gplates
- libLAS
- mapnik
- merkaartor
- mysql-workbench
- openorienteering-mapper
- osm2pgsql
- osmscout-server
- ...

  20 packages built successfully:

- gdal (python38Packages.gdal)
- gdal_2
- libgeotiff
- libspatialite
- mapproxy
- osm2xmap
- proj
- python38Packages.basemap
- python38Packages.labelbox
- python38Packages.owslib
- python38Packages.pyproj
- python38Packages.rasterio
- worldengine-cli (python38Packages.worldengine)
- python39Packages.labelbox
- python39Packages.owslib
- python39Packages.pyproj
- python39Packages.rasterio
- readosm
- spatialite_tools
- valhalla

  4 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/cartopy/default.nix:56:5:
```
   |
56 |     license = licenses.lgpl3;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/basemap/default.nix:38:3:
```
   |
38 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/basemap/default.nix:40:0:
```
   |
40 |     description = "Plot data on map projections with matplotlib";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/basemap/default.nix:46:5:
```
   |
46 |     license = with licenses; [ mit gpl2 ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
