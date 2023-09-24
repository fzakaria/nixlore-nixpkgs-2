From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gdal 3.7.2
Date: Sun, 24 Sep 2023 14:59:02 +0000
Message-ID: <256860.c1732591509@nixpkgs.nixlore.dev>
In-Reply-To: <256860@nixpkgs.nixlore.dev>
References: <256860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256860#issuecomment-1732591509
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I ran this in a `nixpkgs` checkout, so the `-I` arg was `nixpkgs=./.`, but a related test failed:
```
=================================== FAILURES ===================================
__________________________ test_gdallocationinfo_py_6 __________________________

script_path = '/private/tmp/nix-build-gdal-3.7.2.drv-0/source/build/swig/python/gdal-utils/osgeo_utils/samples'

    def test_gdallocationinfo_py_6(script_path):
        """Test -overview"""

        src_ds = gdal.Open("../gcore/data/byte.tif")
        ds = gdal.GetDriverByName("GTiff").CreateCopy(
            "tmp/test_gdallocationinfo_py_6.tif", src_ds
        )
        ds.BuildOverviews("AVERAGE", overviewlist=[2])
        ds = None
        src_ds = None

        ret = test_py_scripts.run_py_script(
            script_path,
            "gdallocationinfo",
            " tmp/test_gdallocationinfo_py_6.tif 10 10 -overview 1",
        )

        gdal.GetDriverByName("GTiff").Delete("tmp/test_gdallocationinfo_py_6.tif")
        expected_ret = """Value: 130"""
>       assert expected_ret in ret
E       AssertionError: assert 'Value: 130' in '\nERROR ret code = -11'

/private/tmp/nix-build-gdal-3.7.2.drv-0/source/build/autotest/pyscripts/test_gdallocationinfo_py.py:124: AssertionError
```
I'm re-running with that skipped too... takes a while because the C++ portion rebuilds each time.
