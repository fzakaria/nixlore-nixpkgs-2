From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geos: 3.9.1 -> 3.10.2
Date: Wed, 30 Mar 2022 03:45:31 +0000
Message-ID: <165322.r925481373@nixpkgs.nixlore.dev>
In-Reply-To: <165322@nixpkgs.nixlore.dev>
References: <165322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165322#pullrequestreview-925481373
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've also ran nix-review on `x86_64-linux`
```
nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/kirillvr/.cache/nixpkgs-review/pr-165322-3/build.nix
error: builder for '/nix/store/h5c6lhkhjv7lwblfylbmgsmh64sk1snf-python3.10-aplpy-2.0.3.drv' failed with exit code 4;
       last 10 log lines:
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > running install tests
       > Matplotlib created a temporary config/cache directory at /build/matplotlib-3t7gk_px because the default path (/homeless-shelter/.config/matplotlib) is not a writable directory; it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.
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
       > Matplotlib created a temporary config/cache directory at /build/matplotlib-23ob226k because the default path (/homeless-shelter/.config/matplotlib) is not a writable directory; it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.
       > ImportError while loading conftest '/build/APLpy-2.0.3/aplpy/conftest.py'.
       > aplpy/__init__.py:14: in <module>
       >     from .core import FITSFigure  # noqa
       > aplpy/core.py:18: in <module>
       >     from astropy.nddata.utils import block_reduce
       > E   ImportError: cannot import name 'block_reduce' from 'astropy.nddata.utils' (/nix/store/lf1kcprqm147jym5fykkgfpg6ddv4ici-python3.9-astropy-5.0/lib/python3.9/site-packages/astropy/nddata/utils.py)
       For full logs, run 'nix log /nix/store/2xnxavh0kc82xhdph0mccfi6nq8g9l34-python3.9-aplpy-2.0.3.drv'.
error: 1 dependencies of derivation '/nix/store/96ya0jmqzriq3v7ihkc6v0fr27mqjwdx-python3.9-spectral-cube-0.6.0.drv' failed to build
error: 4 dependencies of derivation '/nix/store/0v981ccfa0c5ww344cb311v3yi5vb5h6-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zxzq2x1kdzr3fyj7j3xcw3541b64jxjr-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/165322

5 packages marked as broken and skipped:
openspace python310Packages.basemap python310Packages.descartes python39Packages.basemap python39Packages.descartes

8 packages failed to build:
apacheHttpdPackages.mod_tile mapnik perl532Packages.Tirex perl534Packages.Tirex python310Packages.aplpy python310Packages.spectral-cube python39Packages.aplpy python39Packages.spectral-cube

79 packages built:
cloudcompare cura flatcam gdal gdal_2 geos geos39 gmt gplates grass haskellPackages.hgeos libLAS librttopo libspatialite mapcache mapproxy mapserver merkaartor moonraker openorienteering-mapper osmscout-server paraview pdal postgresql11Packages.postgis postgresql12Packages.postgis postgresqlPackages.postgis postgresql14Packages.postgis python310Packages.cartopy python310Packages.fiona python310Packages.flask-admin python310Packages.gdal python310Packages.geoalchemy2 python310Packages.geopandas python310Packages.imgaug python310Packages.opensfm python310Packages.osmnx python310Packages.owslib python310Packages.preprocess-cancellation python310Packages.pygeos python310Packages.pygmt python310Packages.pyosmium python310Packages.pyproj python310Packages.python-mapnik python310Packages.rasterio python310Packages.shapely python310Packages.uranium python310Packages.worldengine python39Packages.cartopy python39Packages.fiona python39Packages.flask-admin python39Packages.geoalchemy2 python39Packages.geopandas python39Packages.imgaug python39Packages.mask-rcnn python39Packages.opensfm python39Packages.osmnx python39Packages.owslib python39Packages.preprocess-cancellation python39Packages.pygeos python39Packages.pygmt python39Packages.pyosmium python39Packages.pyproj python39Packages.python-mapnik python39Packages.rasterio python39Packages.shapely python39Packages.uranium worldengine-cli pytrainer qgis qgis-ltr qlandkartegt qmapshack readosm saga spatialite_tools sumo t-rex udig valhalla

error: build log of '/nix/store/q57677cl70s9izl9sc4ncwmyhya3b7l6-mod_tile-unstable-2017-01-08.drv' is not available
error: build log of '/nix/store/693q5w66lfavla3aixrmgf0licp3xr7x-mod_tile-unstable-2017-01-08' is not available
```

Reviewed-by: kirillrdy <kirillrdy@users.noreply.github.com>
