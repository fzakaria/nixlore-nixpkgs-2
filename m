From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: enable tests
Date: Thu, 05 May 2022 19:06:49 +0000
Message-ID: <166012.c1118952380@nixpkgs.nixlore.dev>
In-Reply-To: <166012@nixpkgs.nixlore.dev>
References: <166012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166012#issuecomment-1118952380
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle Some tests still fail:
```
=========================== short test summary info ============================
FAILED gdrivers/wcs.py::test_wcs_1 - socket.timeout: timed out
FAILED gdrivers/wcs.py::test_wcs_3 - AttributeError: module 'gdaltest' has no...
FAILED gdrivers/wcs.py::test_wcs_4 - AttributeError: module 'gdaltest' has no...
= 3 failed, 7900 passed, 1499 skipped, 3 deselected, 2 xfailed, 25 warnings in 348.59s (0:05:48) =
100 - done.
error: builder for '/nix/store/53wpra5lmfjnbcw26y41p8xj95dnhfz6-gdal-3.4.2.drv' failed with exit code 1;
       last 10 log lines:
       >   /nix/store/xqacz3jw91cgbbjzdi2syd974lp1yrq4-gdal-3.4.2/lib/python3.9/site-packages/osgeo/gdal.py:1528: DeprecationWarning: ApplyVerticalShiftGrid()
will be removed in GDAL 4.0
       >     warn('ApplyVerticalShiftGrid() will be removed in GDAL 4.0', DeprecationWarning)
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED gdrivers/wcs.py::test_wcs_1 - socket.timeout: timed out
       > FAILED gdrivers/wcs.py::test_wcs_3 - AttributeError: module 'gdaltest' has no...
       > FAILED gdrivers/wcs.py::test_wcs_4 - AttributeError: module 'gdaltest' has no...
       > = 3 failed, 7900 passed, 1499 skipped, 3 deselected, 2 xfailed, 25 warnings in 348.59s (0:05:48) =
       > 100 - done.
       For full logs, run 'nix log /nix/store/53wpra5lmfjnbcw26y41p8xj95dnhfz6-gdal-3.4.2.drv'.
error: 1 dependencies of derivation '/nix/store/xyng04zsf2llhi7kqyc5cmk6vmy1brg9-python3-3.9.12-env.drv' failed to build
```
