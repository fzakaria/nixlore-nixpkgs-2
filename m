From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gdal 3.7.2
Date: Sat, 23 Sep 2023 09:47:47 +0000
Message-ID: <256860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256860
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Observed on `aarch64-darwin`: was building postgis, of which gdal is a dependency.

### Build log
```
pyscripts/test_gdal_sieve.py ..                                          [ 98%]
pyscripts/test_gdal_utils.py ...............                             [ 98%]
pyscripts/test_gdalinfo_py.py ..........                                 [ 98%]
pyscripts/test_gdallocationinfo_py.py .F.....                            [ 98%]
pyscripts/test_gdalmove.py ..                                            [ 98%]
pyscripts/test_ogr2ogr_py.py .....ss......s...s......................    [ 99%]
pyscripts/test_ogr_layer_algebra.py .......                              [ 99%]
pyscripts/test_ogrinfo_py.py .............                               [ 99%]
pyscripts/test_ogrmerge.py ............................                  [ 99%]
pyscripts/test_osr_util.py ...                                           [ 99%]
pyscripts/test_pct.py .......                                            [ 99%]
pyscripts/gdal2tiles/test_add_alpha_band_to_string_vrt.py .....          [ 99%]
pyscripts/gdal2tiles/test_add_gdal_warp_options_to_string.py ...         [ 99%]
pyscripts/gdal2tiles/test_nb_data_bands.py .....                         [ 99%]
pyscripts/gdal2tiles/test_option_parser.py .....................         [ 99%]
pyscripts/gdal2tiles/test_reproject_dataset.py ....                      [ 99%]
pyscripts/gdal2tiles/test_setup_input_srs.py ...                         [ 99%]
pyscripts/gdal2tiles/test_setup_no_data_value.py ...                     [ 99%]
pyscripts/gdal2tiles/test_update_alpha_value_for_non_alpha_inputs.py .   [ 99%]
pyscripts/gdal2tiles/test_vsimem.py .                                    [100%]

=================================== FAILURES ===================================
__________________________ test_gdallocationinfo_py_3 __________________________

script_path = '/private/tmp/nix-build-gdal-3.7.2.drv-0/source/build/swig/python/gdal-utils/osgeo_utils/samples'

    def test_gdallocationinfo_py_3(script_path):
        """Test -valonly"""

        ret = test_py_scripts.run_py_script(
            script_path, "gdallocationinfo", " -b 1 -valonly ../gcore/data/byte.tif 0 0"
        )
        expected_ret = """107"""
>       assert ret.startswith(expected_ret)
E       AssertionError: assert False
E        +  where False = <built-in method startswith of str object at 0x12d2d3370>('107')
E        +    where <built-in method startswith of str object at 0x12d2d3370> = '\nERROR ret code = -11'.startswith

/private/tmp/nix-build-gdal-3.7.2.drv-0/source/build/autotest/pyscripts/test_gdallocationinfo_py.py:86: AssertionError
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

Geospatial team: @imincik @sikmir @nh2 @willcohen
@marcweber @dotlambda

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(steve): `"nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/steve/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256860
