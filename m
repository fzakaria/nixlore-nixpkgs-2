From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.pyqtgraph 0.13.3
Date: Mon, 18 Sep 2023 07:09:57 +0000
Message-ID: <255825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255825
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. run `nix-build '<nixpkgs>' -A python3Packages.pyqtgraph`

### Build log
```
error: builder for '/nix/store/rwxlj7y13cl5z6jsdbnd6waybyy2xxyl-python3.11-pyqtgraph-0.13.3.drv' failed with exit code 1;
       last 10 log lines:
       > Removing setuptoolsCheckPhase
       > unpacking sources
       > unpacking source archive /nix/store/i23qika35qja1hx27s7kglyndpk1pflz-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tox.ini
       > patching sources
       > applying patch /nix/store/xri1p7xc25bqwm7kjaralvji87ag0a7m-2de5cd78da92b48e48255be2f41ae332cf8bb675.patch
       > patching file tests/exporters/test_hdf5.py
       > Hunk #1 FAILED at 4.
       > 1 out of 1 hunk FAILED -- saving rejects to file tests/exporters/test_hdf5.py.rej
```
### Additional context

Tried removing the faulty patch and this is the error log:
```
=========================== short test summary info ============================
ERROR tests/opengl/items/test_GLAxisItem.py - AttributeError: 'NoneType' object has no attribute 'glGetError'
ERROR tests/opengl/items/test_GLBarGraphItem.py - AttributeError: 'NoneType' object has no attribute 'glGetError'
ERROR tests/opengl/items/test_GLBoxItem.py - AttributeError: 'NoneType' object has no attribute 'glGetError'
ERROR tests/opengl/items/test_GLGradientLegendItem.py - AttributeError: 'NoneType' object has no attribute 'glGetError'
ERROR tests/opengl/items/test_GLGraphItem.py - AttributeError: 'NoneType' object has no attribute 'glGetError'
ERROR tests/opengl/items/test_GLGridItem.py - AttributeError: 'NoneType' object has no attribute 'glGetError'
ERROR tests/opengl/items/test_GLImageItem.py - AttributeError: 'NoneType' object has no attribute 'glGetError'
ERROR tests/opengl/items/test_GLLinePlotItem.py - AttributeError: 'NoneType' object has no attribute 'glGetError'
ERROR tests/opengl/items/test_GLMeshItem.py - AttributeError: 'NoneType' object has no attribute 'glGetError'
ERROR tests/opengl/items/test_GLScatterPlotItem.py - AttributeError: 'NoneType' object has no attribute 'glGetError'
ERROR tests/opengl/items/test_GLSurfacePlotItem.py - AttributeError: 'NoneType' object has no attribute 'glGetError'
ERROR tests/opengl/items/test_GLTextItem.py - AttributeError: 'NoneType' object has no attribute 'glGetError'
ERROR tests/opengl/items/test_GLVolumeItem.py - AttributeError: 'NoneType' object has no attribute 'glGetError'
!!!!!!!!!!!!!!!!!!! Interrupted: 13 errors during collection !!!!!!!!!!!!!!!!!!!
================== 3 skipped, 4 warnings, 13 errors in 1.78s ===================
/nix/store/7iqlgl4lx5r3sp5smr2baf99aglcibw3-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/qp4rlfzpc9d9vzwyvyvlp1p5qh0dirnb-python3.11-pyqtgraph-0.13.3.drv' failed with exit code 2;
       last 10 log lines:
       > ERROR tests/opengl/items/test_GLImageItem.py - AttributeError: 'NoneType' object has no attribute 'glGetError'
       > ERROR tests/opengl/items/test_GLLinePlotItem.py - AttributeError: 'NoneType' object has no attribute 'glGetError'
       > ERROR tests/opengl/items/test_GLMeshItem.py - AttributeError: 'NoneType' object has no attribute 'glGetError'
       > ERROR tests/opengl/items/test_GLScatterPlotItem.py - AttributeError: 'NoneType' object has no attribute 'glGetError'
       > ERROR tests/opengl/items/test_GLSurfacePlotItem.py - AttributeError: 'NoneType' object has no attribute 'glGetError'
       > ERROR tests/opengl/items/test_GLTextItem.py - AttributeError: 'NoneType' object has no attribute 'glGetError'
       > ERROR tests/opengl/items/test_GLVolumeItem.py - AttributeError: 'NoneType' object has no attribute 'glGetError'
       > !!!!!!!!!!!!!!!!!!! Interrupted: 13 errors during collection !!!!!!!!!!!!!!!!!!!
       > ================== 3 skipped, 4 warnings, 13 errors in 1.78s ===================
       > /nix/store/7iqlgl4lx5r3sp5smr2baf99aglcibw3-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/qp4rlfzpc9d9vzwyvyvlp1p5qh0dirnb-python3.11-pyqtgraph-0.13.3.drv'.
```
### Notify maintainers

@natsukium
@mweinelt
@Artturin

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.44, NixOS, 23.05 (Stoat), 23.05.2664.9034b46dc4c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(flo): `"nixpkgs"`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/home/flo/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255825
