From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netcdf: 4.7.4 -> 4.8.0
Date: Tue, 17 Aug 2021 19:48:54 +0000
Message-ID: <134512.c900583852@nixpkgs.nixlore.dev>
In-Reply-To: <134512@nixpkgs.nixlore.dev>
References: <134512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134512#issuecomment-900583852
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: The below is wrong, I misconfigured my remote builders, so all builds failed. Posting new results in a new post.

~~`nixpkgs-review` results:~~

```
% NIX_PATH=nixpkgs=. nixpkgs-review rev HEAD
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 459, done.
remote: Counting objects: 100% (297/297), done.
remote: Compressing objects: 100% (7/7), done.
remote: Total 459 (delta 291), reused 290 (delta 290), pack-reused 162
Receiving objects: 100% (459/459), 182.63 KiB | 9.61 MiB/s, done.
Resolving deltas: 100% (303/303), completed with 99 local objects.
From https://github.com/NixOS/nixpkgs
   6bb9ad36c52..170ea681e58  master     -> refs/nixpkgs-review/0
$ git worktree add /home/niklas/.cache/nixpkgs-review/rev-1522e69a68336395b60a9abb351c918a5f1904db/nixpkgs 170ea681e5807e81788e924b8259d2a08be4b48a
Preparing worktree (detached HEAD 170ea681e58)
Updating files: 100% (27439/27439), done.
HEAD is now at 170ea681e58 Merge pull request #134462 from r-ryantm/auto-update/pt2-clone
$ nix-env --option system x86_64-linux -f /home/niklas/.cache/nixpkgs-review/rev-1522e69a68336395b60a9abb351c918a5f1904db/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 1522e69a68336395b60a9abb351c918a5f1904db
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/niklas/.cache/nixpkgs-review/rev-1522e69a68336395b60a9abb351c918a5f1904db/nixpkgs -qaP --xml --out-path --show-trace --meta
94 packages updated:
bicgl-unstable bicpl-unstable cdo cloudcompare conglomerate-unstable EBTKS-unstable eccodes eccodes eccodes EZminc-unstable gdal gdal gdal gdal gmt gplates grib-api inormalize libLAS libminc-unstable mapnik MapProxy merkaartor minc-tools-unstable minc-widgets mni_autoreg-unstable mod_tile-unstable N3-unstable nco ncview netcdf (4.7.4 → 4.8.0) netcdf-cxx4 netcdf-fortran netcdf-mpi (4.7.4 → 4.8.0) octave octave octopus oobicpl-unstable OpenOrienteering-Mapper openspace osmscout-server ovito paraview pdal (2.2.0 → 2.3.0) perl5.32.1-Tirex perl5.34.0-Tirex postgis postgis postgis postgis python3.8-arviz python3.8-BoltzTraP2 python3.8-cartopy python3.8-datashader python3.8-Fiona python3.8-geopandas python3.8-h5netcdf python3.8-meshio python3.8-netCDF4 python3.8-osmnx python3.8-pygmt python3.8-pymc3 python3.8-python-mapnik-unstable python3.8-rasterio python3.8-sfepy python3.8-sunpy python3.8-worldengine python3.8-wrf-python python3.9-arviz python3.9-BoltzTraP2 python3.9-cartopy python3.9-datashader python3.9-Fiona python3.9-geopandas python3.9-h5netcdf python3.9-meshio python3.9-netCDF4 python3.9-osmnx python3.9-pygmt python3.9-pymc3 python3.9-python-mapnik-unstable python3.9-rasterio python3.9-sfepy python3.9-sunpy python3.9-worldengine python3.9-wrf-python pytrainer qgis qgis-unwrapped qlandkartegt qmapshack saga sumo udig

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/niklas/.cache/nixpkgs-review/rev-1522e69a68336395b60a9abb351c918a5f1904db/build.nix --builders @@/home/niklas/Sync/config/nix-remote-builders-benaco --option extra-substituters ssh://nix-store-user@corp2.benaco.biz ssh://static-haskell-nix-ci --option builders-use-substitutes true --max-jobs 0
error: unable to start any build; either increase '--max-jobs' or enable remote builds.
       https://nixos.org/nix/manual/#chap-distributed-builds
5 packages marked as broken and skipped:
openspace python38Packages.arviz python38Packages.pymc3 python39Packages.arviz python39Packages.pymc3

82 packages failed to build:
EBTKS apacheHttpdPackages.mod_tile bicgl bicpl cdo conglomerate eccodes ezminc gdal_2 gmt gplates grib-api inormalize libminc mapnik mapproxy merkaartor minc_tools minc_widgets mni_autoreg n3 nco ncview netcdf-mpi netcdfcxx4 netcdffortran octavePackages.ncarray octavePackages.netcdf octopus oobicpl openorienteering-mapper osmscout-server ovito paraview perl532Packages.Tirex perl534Packages.Tirex postgis postgresql11Packages.postgis postgresql12Packages.postgis python38Packages.boltztrap2 python38Packages.cartopy python38Packages.datashader python38Packages.eccodes python38Packages.fiona python38Packages.gdal python38Packages.geopandas python38Packages.h5netcdf python38Packages.meshio python38Packages.netcdf4 python38Packages.osmnx python38Packages.pygmt python38Packages.python-mapnik python38Packages.rasterio python38Packages.sfepy python38Packages.sunpy python38Packages.worldengine python38Packages.wrf-python python39Packages.boltztrap2 python39Packages.cartopy python39Packages.datashader python39Packages.eccodes python39Packages.fiona python39Packages.geopandas python39Packages.h5netcdf python39Packages.meshio python39Packages.netcdf4 python39Packages.osmnx python39Packages.pygmt python39Packages.python-mapnik python39Packages.rasterio python39Packages.sfepy python39Packages.sunpy python39Packages.worldengine python39Packages.wrf-python pytrainer qgis qgis-unwrapped qlandkartegt qmapshack saga sumo udig

5 packages built:
cloudcompare gdal libLAS netcdf pdal
```
