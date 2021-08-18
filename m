From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netcdf: 4.7.4 -> 4.8.0
Date: Wed, 18 Aug 2021 11:25:49 +0000
Message-ID: <134512.c901034997@nixpkgs.nixlore.dev>
In-Reply-To: <134512@nixpkgs.nixlore.dev>
References: <134512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134512#issuecomment-901034997
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Corrected `nixpkgs-review` results on `x86_64` suggest only 1 new build failure:

* `python38Packages.datashader`

Details:

```
error: build of '/nix/store/q26l6wdzgr4ydf2d7h0wh62524wvd75s-python3.8-pytest-astropy-0.8.0.drv' on 'ssh://root@...' failed: builder for '/nix/store/q26l6wdzgr4ydf2d7h0wh62524wvd75s-python3.8-pytest-astropy-0.8.0.drv' failed with exit code 5
error: builder for '/nix/store/q26l6wdzgr4ydf2d7h0wh62524wvd75s-python3.8-pytest-astropy-0.8.0.drv' failed with exit code 1;
       last 10 log lines:
       > pytestCheckPhase
       > Executing pytestCheckPhase
       > ============================= test session starts ==============================
       > platform linux -- Python 3.8.11, pytest-6.2.4, py-1.10.0, pluggy-0.13.1
       > rootdir: /build/pytest-astropy-0.8.0
       > plugins: hypothesis-6.14.0, astropy-header-0.1.2, doctestplus-0.9.0, filter-subpackage-0.1.1, cov-2.12.1, remotedata-0.3.2, openfiles-0.5.0, arraydiff-0.3
       > collected 0 items
       >
       > ============================ no tests ran in 0.02s =============================
       > builder for '/nix/store/q26l6wdzgr4ydf2d7h0wh62524wvd75s-python3.8-pytest-astropy-0.8.0.drv' failed with exit code 5
       For full logs, run 'nix log /nix/store/q26l6wdzgr4ydf2d7h0wh62524wvd75s-python3.8-pytest-astropy-0.8.0.drv'.
error: 1 dependencies of derivation '/nix/store/p5sf2i6ka9v08kl7flv3kxx9p7l0azig-python3.8-asdf-2.8.1.drv' failed to build
error: 2 dependencies of derivation '/nix/store/g4lkmnp1cjhj2c85nw591vkga31sjvjj-python3.8-sunpy-3.0.1.drv' failed to build
error: build of '/nix/store/bfy0wn62snv1qqbhcrrakjaf4xvhcf8d-python3.9-pytest-astropy-0.8.0.drv' on 'ssh://root@...' failed: builder for '/nix/store/bfy0wn62snv1qqbhcrrakjaf4xvhcf8d-python3.9-pytest-astropy-0.8.0.drv' failed with exit code 5
error: builder for '/nix/store/bfy0wn62snv1qqbhcrrakjaf4xvhcf8d-python3.9-pytest-astropy-0.8.0.drv' failed with exit code 1;
       last 10 log lines:
       > pytestCheckPhase
       > Executing pytestCheckPhase
       > ============================= test session starts ==============================
       > platform linux -- Python 3.9.6, pytest-6.2.4, py-1.10.0, pluggy-0.13.1
       > rootdir: /build/pytest-astropy-0.8.0
       > plugins: hypothesis-6.14.0, astropy-header-0.1.2, doctestplus-0.9.0, filter-subpackage-0.1.1, cov-2.12.1, remotedata-0.3.2, openfiles-0.5.0, arraydiff-0.3
       > collected 0 items
       >
       > ============================ no tests ran in 0.02s =============================
       > builder for '/nix/store/bfy0wn62snv1qqbhcrrakjaf4xvhcf8d-python3.9-pytest-astropy-0.8.0.drv' failed with exit code 5
       For full logs, run 'nix log /nix/store/bfy0wn62snv1qqbhcrrakjaf4xvhcf8d-python3.9-pytest-astropy-0.8.0.drv'.
error: 1 dependencies of derivation '/nix/store/wsznzwjfv53ldf5dhk0l7689wmxfxglp-python3.9-asdf-2.8.1.drv' failed to build
error: 2 dependencies of derivation '/nix/store/qlsb0y9199da4j19xr02hyypd9bw3qfw-python3.9-sunpy-3.0.1.drv' failed to build
[21/0/39 built (2 failed), 5 copied (23.6 MiB), 9.1 MiB DL] building gplates-2.2.0 on ssh:[21/0/39 built (2 failed), 5 copied (23.6 MiB)error: build of '/nix/store/ad5rfbz3g0nd2mvjgd6d1b84yxbqp626-python3.8-datashader-0.13.0.drv' on 'ssh://...' failed: builder for '/nix/store/ad5rfbz3g0nd2mvjgd6d1b84yxbqp626-python3.8-datashader-0.13.0.drv' failed with exit code 1
error: builder for '/nix/store/ad5rfbz3g0nd2mvjgd6d1b84yxbqp626-python3.8-datashader-0.13.0.drv' failed with exit code 1;
       last 10 log lines:
       >
       > datashader/tests/test_xarray.py: 24 warnings
       >   /build/datashader-0.13.0/datashader/core.py:1185: PendingDeprecationWarning: dropping variables using `drop` will be deprecated; using drop_vars is encouraged.
       >     source = source.drop([col for col in columns if col not in cols_to_keep])
       >
       > -- Docs: https://docs.pytest.org/en/stable/warnings.html
       > =========================== short test summary info ============================
       > FAILED datashader/tests/test_quadmesh.py::test_raster_quadmesh_autorange_reversed[dask.array]
       > ===== 1 failed, 409 passed, 36 skipped, 105 warnings in 122.20s (0:02:02) ======
       > builder for '/nix/store/ad5rfbz3g0nd2mvjgd6d1b84yxbqp626-python3.8-datashader-0.13.0.drv' failed with exit code 1
       For full logs, run 'nix log /nix/store/ad5rfbz3g0nd2mvjgd6d1b84yxbqp626-python3.8-datashader-0.13.0.drv'.
error: 3 dependencies of derivation '/nix/store/yd6h6gfhabpr7zi8ahfz7jwsahmgv7nc-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rz3zbw3kvjdyks6w7syf0s7kgzf966w0-review-shell.drv' failed to build

5 packages marked as broken and skipped:
openspace python38Packages.arviz python38Packages.pymc3 python39Packages.arviz python39Packages.pymc3

3 packages failed to build:
python38Packages.datashader python38Packages.sunpy python39Packages.sunpy

84 packages built:
EBTKS apacheHttpdPackages.mod_tile bicgl bicpl cdo cloudcompare conglomerate eccodes ezminc gdal gdal_2 gmt gplates grib-api inormalize libLAS libminc mapnik mapproxy merkaartor minc_tools minc_widgets mni_autoreg n3 nco ncview netcdf netcdf-mpi netcdfcxx4 netcdffortran octavePackages.ncarray octavePackages.netcdf octopus oobicpl openorienteering-mapper osmscout-server ovito paraview pdal perl532Packages.Tirex perl534Packages.Tirex postgis postgresql11Packages.postgis postgresql12Packages.postgis python38Packages.boltztrap2 python38Packages.cartopy python38Packages.eccodes python38Packages.fiona python38Packages.gdal python38Packages.geopandas python38Packages.h5netcdf python38Packages.meshio python38Packages.netcdf4 python38Packages.osmnx python38Packages.pygmt python38Packages.python-mapnik python38Packages.rasterio python38Packages.sfepy python38Packages.worldengine python38Packages.wrf-python python39Packages.boltztrap2 python39Packages.cartopy python39Packages.datashader python39Packages.eccodes python39Packages.fiona python39Packages.geopandas python39Packages.h5netcdf python39Packages.meshio python39Packages.netcdf4 python39Packages.osmnx python39Packages.pygmt python39Packages.python-mapnik python39Packages.rasterio python39Packages.sfepy python39Packages.worldengine python39Packages.wrf-python pytrainer qgis qgis-unwrapped qlandkartegt qmapshack saga sumo udig
```

Result _before_ this PR (triggered with just a newline change in `netcdf`'s build scripts:

```
error: build of '/nix/store/bfy0wn62snv1qqbhcrrakjaf4xvhcf8d-python3.9-pytest-astropy-0.8.0.drv' on 'ssh://root@gpu-...' failed: builder for '/nix/store/bfy0wn62snv1qqbhcrrakjaf4xvhcf8d-python3.9-pytest-astropy-0.8.0.drv' failed with exit code 5
error: builder for '/nix/store/bfy0wn62snv1qqbhcrrakjaf4xvhcf8d-python3.9-pytest-astropy-0.8.0.drv' failed with exit code 1;
       last 10 log lines:
       > pytestCheckPhase
       > Executing pytestCheckPhase
       > ============================= test session starts ==============================
       > platform linux -- Python 3.9.6, pytest-6.2.4, py-1.10.0, pluggy-0.13.1
       > rootdir: /build/pytest-astropy-0.8.0
       > plugins: hypothesis-6.14.0, astropy-header-0.1.2, doctestplus-0.9.0, filter-subpackage-0.1.1, cov-2.12.1, remotedata-0.3.2, openfiles-0.5.0, arraydiff-0.3
       > collected 0 items
       >
       > ============================ no tests ran in 0.01s =============================
       > builder for '/nix/store/bfy0wn62snv1qqbhcrrakjaf4xvhcf8d-python3.9-pytest-astropy-0.8.0.drv' failed with exit code 5
       For full logs, run 'nix log /nix/store/bfy0wn62snv1qqbhcrrakjaf4xvhcf8d-python3.9-pytest-astropy-0.8.0.drv'.
error: 1 dependencies of derivation '/nix/store/wsznzwjfv53ldf5dhk0l7689wmxfxglp-python3.9-asdf-2.8.1.drv' failed to build
error: build of '/nix/store/q26l6wdzgr4ydf2d7h0wh62524wvd75s-python3.8-pytest-astropy-0.8.0.drv' on 'ssh://root@ram256g-...' failed: builder for '/nix/store/q26l6wdzgr4ydf2d7h0wh62524wvd75s-python3.8-pytest-astropy-0.8.0.drv' failed with exit code 5
error: builder for '/nix/store/q26l6wdzgr4ydf2d7h0wh62524wvd75s-python3.8-pytest-astropy-0.8.0.drv' failed with exit code 1;
       last 10 log lines:
       > pytestCheckPhase
       > Executing pytestCheckPhase
       > ============================= test session starts ==============================
       > platform linux -- Python 3.8.11, pytest-6.2.4, py-1.10.0, pluggy-0.13.1
       > rootdir: /build/pytest-astropy-0.8.0
       > plugins: hypothesis-6.14.0, astropy-header-0.1.2, doctestplus-0.9.0, filter-subpackage-0.1.1, cov-2.12.1, remotedata-0.3.2, openfiles-0.5.0, arraydiff-0.3
       > collected 0 items
       >
       > ============================ no tests ran in 0.01s =============================
       > builder for '/nix/store/q26l6wdzgr4ydf2d7h0wh62524wvd75s-python3.8-pytest-astropy-0.8.0.drv' failed with exit code 5
       For full logs, run 'nix log /nix/store/q26l6wdzgr4ydf2d7h0wh62524wvd75s-python3.8-pytest-astropy-0.8.0.drv'.
error: 1 dependencies of derivation '/nix/store/p5sf2i6ka9v08kl7flv3kxx9p7l0azig-python3.8-asdf-2.8.1.drv' failed to build
[2/4/95 built (2 failed), 4 copied (1.5 MiB), 0.0 MiB DL] building netcdf-4.7.4 on ssh://root@...: /nix/store/can473ld4dc8izcjlm4i5daxsh1yl5d8-bash-4.4-p23/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I..  -I../include -I../oc2    -error: 2 dependencies of derivation '/nix/store/6610ag91xxxhz2r975bji4vkl0j72g7j-python3.8-sunpy-3.0.1.drv' failed to build
error: 2 dependencies of derivation '/nix/store/qmv4v4h8ikrl0r7whzblwawwjfc9ksda-python3.9-sunpy-3.0.1.drv' failed to build
[7/45/93 built (2 failed), 68 copied (959.6 MiB), 0.0 MiB DL] building gdal-3.2.2 on ssh:/[2/53/93 built (2 failed), 83 copied (1110.2 M[2/53/93 built (2 failed), 83 copied (1110.2 MiB), 0.0 MiB DL] building ovito-3.4.0 on ssh://root@gpu-...: [ 94%] Building CX[2error: 2 dependencies of derivation '/nix/store/kyszljsfrpdnp7dfxgqjd7cskajciyg6-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1ak5nm3nyfax7fkck46k4yx1l11g3hhf-review-shell.drv' failed to build

5 packages marked as broken and skipped:
openspace python38Packages.arviz python38Packages.pymc3 python39Packages.arviz python39Packages.pymc3

2 packages failed to build:
python38Packages.sunpy python39Packages.sunpy
```
