From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cartopy Build Fails on Darwin
Date: Mon, 31 Aug 2020 19:24:00 +0000
Message-ID: <96864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96864
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Cartopy build/installation fails on the test stage on Darwin

**To Reproduce**
```
nix-shell -p python3Packages.cartopy
```
**Expected behavior**

Cartopy installs correctly

**Additional context**

Error log:
```
removing build/bdist.macosx-10.6-x86_64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/private/var/folders/l1/hgxljmwd51vdlxhnnd272mqm0000gn/T/nix-build-python3.8-cartopy-0.17.0.drv-0/Cartopy-0.17.0/dist /private/var/folders/l1/hgxljmwd51vdlxhnnd272mqm0000gn/T/nix-build-python3.8-cartopy-0.17.0.drv-0/Cartopy-0.17.0
Processing ./Cartopy-0.17.0-cp38-cp38-macosx_10_12_x86_64.whl
Requirement already satisfied: shapely>=1.5.6 in /nix/store/h441vn85x03cq3cisjp6dic6spmpyckk-python3.8-Shapely-1.7.0/lib/python3.8/site-packages (from Cartopy==0.17.0) (1.7.0)
Requirement already satisfied: pyshp>=1.1.4 in /nix/store/xnjvc4d0sy8y8q5jgi4n7cb6wx7s4rks-python3.8-pyshp-2.1.0/lib/python3.8/site-packages (from Cartopy==0.17.0) (2.1.0)
Requirement already satisfied: six>=1.3.0 in /nix/store/viy4w5bcrmv61hvji60f7pl1i72hxcp9-python3.8-six-1.15.0/lib/python3.8/site-packages (from Cartopy==0.17.0) (1.15.0)
Requirement already satisfied: setuptools>=0.7.2 in /nix/store/q9yb407f6hhhaa6jxsd1qaf08vd4dfaq-python3.8-setuptools-47.3.1/lib/python3.8/site-packages (from Cartopy==0.17.0) (47.3.1.post20200810)
Requirement already satisfied: numpy>=1.10 in /nix/store/4x24142jq0wjx5l63jcdypid7q3c40wn-python3.8-numpy-1.19.1/lib/python3.8/site-packages (from Cartopy==0.17.0) (1.19.1)
Installing collected packages: Cartopy
Successfully installed Cartopy-0.17.0
/private/var/folders/l1/hgxljmwd51vdlxhnnd272mqm0000gn/T/nix-build-python3.8-cartopy-0.17.0.drv-0/Cartopy-0.17.0
Finished executing pipInstallPhase
post-installation fixup
strip is /nix/store/4jhsnmp85b2y30cwyg3xzyffdzzbqasz-cctools-binutils-darwin-927.0.2/bin/strip
stripping (with command strip and flags -S) in /nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib
patching script interpreter paths in /nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
============================= test session starts ==============================
platform darwin -- Python 3.8.5, pytest-4.6.9, py-1.8.2, pluggy-0.13.1
rootdir: /private/var/folders/l1/hgxljmwd51vdlxhnnd272mqm0000gn/T/nix-build-python3.8-cartopy-0.17.0.drv-0/Cartopy-0.17.0, inifile: setup.cfg
collected 314 items / 23 errors / 36 deselected / 255 selected

==================================== ERRORS ====================================
________________ ERROR collecting tests/io/test_downloaders.py _________________
ImportError while importing test module '/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/io/test_downloaders.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/io/test_downloaders.py:29: in <module>
    from cartopy.tests.mpl.test_caching import CallCounter
/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/__init__.py:29: in <module>
    import matplotlib as mpl
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:174: in <module>
    _check_versions()
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:159: in _check_versions
    from . import ft2font
E   ImportError: dynamic module does not define module export function (PyInit_ft2font)
____________________ ERROR collecting tests/io/test_srtm.py ____________________
ImportError while importing test module '/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/io/test_srtm.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/io/test_srtm.py:29: in <module>
    from .test_downloaders import download_to_temp  # noqa: F401 (used as fixture)
/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/io/test_downloaders.py:29: in <module>
    from cartopy.tests.mpl.test_caching import CallCounter
/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/__init__.py:29: in <module>
    import matplotlib as mpl
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:174: in <module>
    _check_versions()
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:159: in _check_versions
    from . import ft2font
E   ImportError: dynamic module does not define module export function (PyInit_ft2font)
___________________ ERROR collecting tests/mpl/test_axes.py ____________________
ImportError while importing test module '/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/test_axes.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/__init__.py:29: in <module>
    import matplotlib as mpl
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:174: in <module>
    _check_versions()
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:159: in _check_versions
    from . import ft2font
E   ImportError: dynamic module does not define module export function (PyInit_ft2font)
__________________ ERROR collecting tests/mpl/test_caching.py __________________
ImportError while importing test module '/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/test_caching.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/__init__.py:29: in <module>
    import matplotlib as mpl
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:174: in <module>
    _check_versions()
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:159: in _check_versions
    from . import ft2font
E   ImportError: dynamic module does not define module export function (PyInit_ft2font)
__________________ ERROR collecting tests/mpl/test_contour.py __________________
ImportError while importing test module '/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/test_contour.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/__init__.py:29: in <module>
    import matplotlib as mpl
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:174: in <module>
    _check_versions()
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:159: in _check_versions
    from . import ft2font
E   ImportError: dynamic module does not define module export function (PyInit_ft2font)
____________________ ERROR collecting tests/mpl/test_crs.py ____________________
ImportError while importing test module '/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/test_crs.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/__init__.py:29: in <module>
    import matplotlib as mpl
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:174: in <module>
    _check_versions()
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:159: in _check_versions
    from . import ft2font
E   ImportError: dynamic module does not define module export function (PyInit_ft2font)
_________________ ERROR collecting tests/mpl/test_examples.py __________________
ImportError while importing test module '/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/test_examples.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/__init__.py:29: in <module>
    import matplotlib as mpl
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:174: in <module>
    _check_versions()
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:159: in _check_versions
    from . import ft2font
E   ImportError: dynamic module does not define module export function (PyInit_ft2font)
______________ ERROR collecting tests/mpl/test_feature_artist.py _______________
ImportError while importing test module '/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/test_feature_artist.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/__init__.py:29: in <module>
    import matplotlib as mpl
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:174: in <module>
    _check_versions()
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:159: in _check_versions
    from . import ft2font
E   ImportError: dynamic module does not define module export function (PyInit_ft2font)
_________________ ERROR collecting tests/mpl/test_features.py __________________
ImportError while importing test module '/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/test_features.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/__init__.py:29: in <module>
    import matplotlib as mpl
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:174: in <module>
    _check_versions()
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:159: in _check_versions
    from . import ft2font
E   ImportError: dynamic module does not define module export function (PyInit_ft2font)
_________________ ERROR collecting tests/mpl/test_gridliner.py _________________
ImportError while importing test module '/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/test_gridliner.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/__init__.py:29: in <module>
    import matplotlib as mpl
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:174: in <module>
    _check_versions()
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:159: in _check_versions
    from . import ft2font
E   ImportError: dynamic module does not define module export function (PyInit_ft2font)
__________________ ERROR collecting tests/mpl/test_images.py ___________________
ImportError while importing test module '/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/test_images.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/__init__.py:29: in <module>
    import matplotlib as mpl
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:174: in <module>
    _check_versions()
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:159: in _check_versions
    from . import ft2font
E   ImportError: dynamic module does not define module export function (PyInit_ft2font)
_______________ ERROR collecting tests/mpl/test_img_transform.py _______________
ImportError while importing test module '/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/test_img_transform.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/__init__.py:29: in <module>
    import matplotlib as mpl
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:174: in <module>
    _check_versions()
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:159: in _check_versions
    from . import ft2font
E   ImportError: dynamic module does not define module export function (PyInit_ft2font)
______________ ERROR collecting tests/mpl/test_mpl_integration.py ______________
ImportError while importing test module '/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/test_mpl_integration.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/__init__.py:29: in <module>
    import matplotlib as mpl
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:174: in <module>
    _check_versions()
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:159: in _check_versions
    from . import ft2font
E   ImportError: dynamic module does not define module export function (PyInit_ft2font)
________________ ERROR collecting tests/mpl/test_nightshade.py _________________
ImportError while importing test module '/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/test_nightshade.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/__init__.py:29: in <module>
    import matplotlib as mpl
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:174: in <module>
    _check_versions()
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:159: in _check_versions
    from . import ft2font
E   ImportError: dynamic module does not define module export function (PyInit_ft2font)
___________________ ERROR collecting tests/mpl/test_patch.py ___________________
ImportError while importing test module '/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/test_patch.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/__init__.py:29: in <module>
    import matplotlib as mpl
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:174: in <module>
    _check_versions()
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:159: in _check_versions
    from . import ft2font
E   ImportError: dynamic module does not define module export function (PyInit_ft2font)
___________________ ERROR collecting tests/mpl/test_plots.py ___________________
ImportError while importing test module '/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/test_plots.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/__init__.py:29: in <module>
    import matplotlib as mpl
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:174: in <module>
    _check_versions()
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:159: in _check_versions
    from . import ft2font
E   ImportError: dynamic module does not define module export function (PyInit_ft2font)
_______________ ERROR collecting tests/mpl/test_pseudo_color.py ________________
ImportError while importing test module '/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/test_pseudo_color.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/__init__.py:29: in <module>
    import matplotlib as mpl
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:174: in <module>
    _check_versions()
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:159: in _check_versions
    from . import ft2font
E   ImportError: dynamic module does not define module export function (PyInit_ft2font)
__________________ ERROR collecting tests/mpl/test_quiver.py ___________________
ImportError while importing test module '/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/test_quiver.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/__init__.py:29: in <module>
    import matplotlib as mpl
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:174: in <module>
    _check_versions()
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:159: in _check_versions
    from . import ft2font
E   ImportError: dynamic module does not define module export function (PyInit_ft2font)
________________ ERROR collecting tests/mpl/test_set_extent.py _________________
ImportError while importing test module '/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/test_set_extent.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/__init__.py:29: in <module>
    import matplotlib as mpl
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:174: in <module>
    _check_versions()
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:159: in _check_versions
    from . import ft2font
E   ImportError: dynamic module does not define module export function (PyInit_ft2font)
______________ ERROR collecting tests/mpl/test_shapely_to_mpl.py _______________
ImportError while importing test module '/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/test_shapely_to_mpl.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/__init__.py:29: in <module>
    import matplotlib as mpl
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:174: in <module>
    _check_versions()
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:159: in _check_versions
    from . import ft2font
E   ImportError: dynamic module does not define module export function (PyInit_ft2font)
__________________ ERROR collecting tests/mpl/test_ticker.py ___________________
ImportError while importing test module '/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/test_ticker.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/__init__.py:29: in <module>
    import matplotlib as mpl
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:174: in <module>
    _check_versions()
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:159: in _check_versions
    from . import ft2font
E   ImportError: dynamic module does not define module export function (PyInit_ft2font)
___________________ ERROR collecting tests/mpl/test_ticks.py ___________________
ImportError while importing test module '/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/test_ticks.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/__init__.py:29: in <module>
    import matplotlib as mpl
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:174: in <module>
    _check_versions()
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:159: in _check_versions
    from . import ft2font
E   ImportError: dynamic module does not define module export function (PyInit_ft2font)
_______________ ERROR collecting tests/mpl/test_web_services.py ________________
ImportError while importing test module '/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/test_web_services.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b4s2wzkl9hf8sk371bvp7w9d85lps2b5-python3.8-cartopy-0.17.0/lib/python3.8/site-packages/cartopy/tests/mpl/__init__.py:29: in <module>
    import matplotlib as mpl
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:174: in <module>
    _check_versions()
/nix/store/gccyazihfyb0jmmc7rxxqbvdjjl64xgf-python3.8-matplotlib-3.3.0/lib/python3.8/site-packages/matplotlib/__init__.py:159: in _check_versions
    from . import ft2font
E   ImportError: dynamic module does not define module export function (PyInit_ft2font)
!!!!!!!!!!!!!!!!!!! Interrupted: 23 errors during collection !!!!!!!!!!!!!!!!!!!
=================== 36 deselected, 23 error in 3.65 seconds ====================
builder for '/nix/store/9zpwmzp1i1kmkc6i65vahqzqgw34y25w-python3.8-cartopy-0.17.0.drv' failed with exit code 2
error: build of '/nix/store/9zpwmzp1i1kmkc6i65vahqzqgw34y25w-python3.8-cartopy-0.17.0.drv' failed
```
**Notify maintainers**

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                      (base)
these paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/jp0dabbpzkxpb5gk2mynfn9jhhdk5h5x-nix-info
  /nix/store/jvvm83ml3kafxz07p2j8ncqryajrasc2-DarwinTools-1
copying path '/nix/store/jvvm83ml3kafxz07p2j8ncqryajrasc2-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/jp0dabbpzkxpb5gk2mynfn9jhhdk5h5x-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.5.0, macOS 10.15.5`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(noah): `"nixpkgs-20.09pre238494.96745f02283"`
 - nixpkgs: `/Users/noah/.nix-defexpr/channels/nixpkgs`

```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python3Packages.cartopy
```
cc @mredaelli

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96864
