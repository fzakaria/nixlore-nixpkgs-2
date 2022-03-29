From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geos: 3.9.1 -> 3.10.2
Date: Tue, 29 Mar 2022 19:32:09 +0000
Message-ID: <165322.c1082295072@nixpkgs.nixlore.dev>
In-Reply-To: <165322@nixpkgs.nixlore.dev>
References: <165322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165322#issuecomment-1082295072
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` is getting stuck on hung up on python3.9-OpenSfM, but everything except for python-astropy seems to be generally working, with these changes:
```
$ nixpkgs-review pr 165322 --post-result
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/165322/head:refs/nixpkgs-review/1
From https://github.com/NixOS/nixpkgs
   2d09f87a891..855e992a7af  master                -> refs/nixpkgs-review/0
 + 5459b21241f...bf678f2ac0a refs/pull/165322/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/wcohen/.cache/nixpkgs-review/pr-165322-4/nixpkgs 855e992a7af8461486f81906fca2a9ee1956c4cf
Preparing worktree (detached HEAD 855e992a7af)
Updating files: 100% (30077/30077), done.
HEAD is now at 855e992a7af Merge pull request #166251 from mweinelt/home-assistant
$ nix-env --option system x86_64-linux -f /home/wcohen/.cache/nixpkgs-review/pr-165322-4/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff bf678f2ac0aeaa0f69d671d1d7783b6675434b50
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/wcohen/.cache/nixpkgs-review/pr-165322-4/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package added:
geos39 (init at 3.9.2)

91 packages updated:
cloudcompare-unstable cura flatcam gdal gdal gdal gdal geos (3.9.1 → 3.10.2) gmt gplates grass libLAS librttopo libspatialite mapcache mapnik MapProxy mapserver merkaartor mod_tile-unstable moonraker-unstable OpenOrienteering-Mapper openspace osmscout-server paraview pdal perl5.32.1-Tirex perl5.34.0-Tirex postgis postgis postgis postgis python3.10-aplpy python3.10-basemap python3.10-cartopy python3.10-descartes python3.10-fiona python3.10-flask-admin python3.10-GeoAlchemy2 python3.10-geopandas python3.10-imgaug python3.10-OpenSfM-unstable python3.10-osmnx python3.10-OWSLib python3.10-preprocess-cancellation python3.10-pygeos python3.10-pygmt python3.10-pyosmium python3.10-pyproj python3.10-python-mapnik-unstable python3.10-rasterio python3.10-Shapely python3.10-spectral-cube python3.10-uranium python3.10-worldengine python3.9-aplpy python3.9-basemap python3.9-cartopy python3.9-descartes python3.9-fiona python3.9-flask-admin python3.9-GeoAlchemy2 python3.9-geopandas python3.9-imgaug python3.9-mask-rcnn python3.9-OpenSfM-unstable python3.9-osmnx python3.9-OWSLib python3.9-preprocess-cancellation python3.9-pygeos python3.9-pygmt python3.9-pyosmium python3.9-pyproj python3.9-python-mapnik-unstable python3.9-rasterio python3.9-Shapely python3.9-spectral-cube python3.9-uranium python3.9-worldengine pytrainer qgis qgis qlandkartegt qmapshack readosm saga spatialite-tools sumo t-rex udig valhalla

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/wcohen/.cache/nixpkgs-review/pr-165322-4/build.nix
error: builder for '/nix/store/h5c6lhkhjv7lwblfylbmgsmh64sk1snf-python3.10-aplpy-2.0.3.drv' failed with exit code 4;
       last 10 log lines:
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > running install tests
       > Matplotlib created a temporary config/cache directory at /build/matplotlib-e2elue96 because the default path (/homeless-shelter/.config/matplotlib) is not a writable directory; it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.
       > ImportError while loading conftest '/build/APLpy-2.0.3/aplpy/conftest.py'.
       > aplpy/__init__.py:14: in <module>
       >     from .core import FITSFigure  # noqa
       > aplpy/core.py:18: in <module>
       >     from astropy.nddata.utils import block_reduce
       > E   ImportError: cannot import name 'block_reduce' from 'astropy.nddata.utils' (/nix/store/3s6bfl12l6d9f976yz631b55hvqmg39f-python3.10-astropy-5.0/lib/python3.10/site-packages/astropy/nddata/utils.py)
       For full logs, run 'nix log /nix/store/h5c6lhkhjv7lwblfylbmgsmh64sk1snf-python3.10-aplpy-2.0.3.drv'.
error: 1 dependencies of derivation '/nix/store/pszg1qj10bqcpm3z1biaqbh72amfnrzj-python3.10-spectral-cube-0.6.0.drv' failed to build
error: builder for '/nix/store/2xnxavh0kc82xhdph0mccfi6nq8g9l34-python3.9-aplpy-2.0.3.drv' failed with exit code 4;
       last 10 log lines:
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > running install tests
       > Matplotlib created a temporary config/cache directory at /build/matplotlib-q3xlbe5m because the default path (/homeless-shelter/.config/matplotlib) is not a writable directory; it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.
       > ImportError while loading conftest '/build/APLpy-2.0.3/aplpy/conftest.py'.
       > aplpy/__init__.py:14: in <module>
       >     from .core import FITSFigure  # noqa
       > aplpy/core.py:18: in <module>
       >     from astropy.nddata.utils import block_reduce
       > E   ImportError: cannot import name 'block_reduce' from 'astropy.nddata.utils' (/nix/store/lf1kcprqm147jym5fykkgfpg6ddv4ici-python3.9-astropy-5.0/lib/python3.9/site-packages/astropy/nddata/utils.py)
       For full logs, run 'nix log /nix/store/2xnxavh0kc82xhdph0mccfi6nq8g9l34-python3.9-aplpy-2.0.3.drv'.
error: 1 dependencies of derivation '/nix/store/96ya0jmqzriq3v7ihkc6v0fr27mqjwdx-python3.9-spectral-cube-0.6.0.drv' failed to build
[2/55/59 built (2 failed), 6 copied (43.2/43.2 MiB), 17.8 MiB DL] building python3.9-OpenSfM-unstable-2022-03-10 (pytestCheckPhase): opensfm/test/test_reconstruction_alignment.py ........                   [ 75%]
```
