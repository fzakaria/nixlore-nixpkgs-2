From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin: importing numpy fails because libblas.dylib cannot be found
Date: Tue, 31 Aug 2021 01:47:41 +0000
Message-ID: <136256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136256
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cannot import `numpy` on Darwin because `dlopen` cannot find `libblas.dylib`.
```
dlopen(/nix/store/g3csla2ac9pvsadsvrpwh5gywpfki88x-python3.9-numpy-1.20.3/lib/python3.9/site-packages/numpy/core/_multiarray_umath.cpython-39-darwin.so, 2): Library not loaded: libblas.dylib
```
### Steps To Reproduce

On nixpkgs `master`, but it fails on 20.09 and 21.05 too (does nobody uses NumPy on Darwin?):
```
$ nix-shell -I nixpkgs=$(pwd) -p python3Packages.numpy --run 'python -c "import numpy"'
Traceback (most recent call last):
  File "/nix/store/g3csla2ac9pvsadsvrpwh5gywpfki88x-python3.9-numpy-1.20.3/lib/python3.9/site-packages/numpy/core/__init__.py", line 22, in <module>
    from . import multiarray
  File "/nix/store/g3csla2ac9pvsadsvrpwh5gywpfki88x-python3.9-numpy-1.20.3/lib/python3.9/site-packages/numpy/core/multiarray.py", line 12, in <module>
    from . import overrides
  File "/nix/store/g3csla2ac9pvsadsvrpwh5gywpfki88x-python3.9-numpy-1.20.3/lib/python3.9/site-packages/numpy/core/overrides.py", line 7, in <module>
    from numpy.core._multiarray_umath import (
ImportError: dlopen(/nix/store/g3csla2ac9pvsadsvrpwh5gywpfki88x-python3.9-numpy-1.20.3/lib/python3.9/site-packages/numpy/core/_multiarray_umath.cpython-39-darwin.so, 2): Library not loaded: libblas.dylib
  Referenced from: /nix/store/g3csla2ac9pvsadsvrpwh5gywpfki88x-python3.9-numpy-1.20.3/lib/python3.9/site-packages/numpy/core/_multiarray_umath.cpython-39-darwin.so
  Reason: image not found

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/g3csla2ac9pvsadsvrpwh5gywpfki88x-python3.9-numpy-1.20.3/lib/python3.9/site-packages/numpy/__init__.py", line 145, in <module>
    from . import core
  File "/nix/store/g3csla2ac9pvsadsvrpwh5gywpfki88x-python3.9-numpy-1.20.3/lib/python3.9/site-packages/numpy/core/__init__.py", line 48, in <module>
    raise ImportError(msg)
ImportError: 

IMPORTANT: PLEASE READ THIS FOR ADVICE ON HOW TO SOLVE THIS ISSUE!

Importing the numpy C-extensions failed. This error can happen for
many reasons, often due to issues with your setup or how NumPy was
installed.

We have compiled some common reasons and troubleshooting tips at:

    https://numpy.org/devdocs/user/troubleshooting-importerror.html

Please note and check the following:

  * The Python version is: Python3.9 from "/nix/store/amn854jw94m1cph654w91pfyvz5r5a6h-python3-3.9.6/bin/python"
  * The NumPy version is: "1.20.3"

and make sure that they are the versions you expect.
Please carefully study the documentation linked above for further help.

Original error was: dlopen(/nix/store/g3csla2ac9pvsadsvrpwh5gywpfki88x-python3.9-numpy-1.20.3/lib/python3.9/site-packages/numpy/core/_multiarray_umath.cpython-39-darwin.so, 2): Library not loaded: libblas.dylib
  Referenced from: /nix/store/g3csla2ac9pvsadsvrpwh5gywpfki88x-python3.9-numpy-1.20.3/lib/python3.9/site-packages/numpy/core/_multiarray_umath.cpython-39-darwin.so
  Reason: image not found
```
The workaround in to set this on `shell.nix`, but it is annoying to remember it:
```
DYLD_FALLBACK_LIBRARY_PATH = "${numpy.blas}/lib";
```
### Expected behavior

Importing `numpy` doesn't fail.

### Notify maintainers

@fridh

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.4.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(smancill): `"nixpkgs-21.05pre294098.50d17a46639, unstable-21.11pre310022.14b0f20fa1f"`
 - nixpkgs: `/Users/smancill/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- python3Packages.numpy
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136256
