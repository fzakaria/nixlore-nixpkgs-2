From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing runtime dependencies in `python3Packages.spectral_cube`
Date: Tue, 31 Aug 2021 13:40:37 +0000
Message-ID: <136294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136294
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`python3Packages.spectral_cube` has a couple of missing dependencies: `six` and `dask`.

### Steps To Reproduce
Steps to reproduce the behavior:
```console
% nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz -p python3Packages.spectral-cube --run python
```
```py
Python 3.9.6 (default, Aug 28 2021, 21:36:55) 
[Clang 7.1.0 (tags/RELEASE_710/final)] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> import spectral_cube
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/1iv6c5qdq11l80w4dhnb8d5qm9rvqjhv-python3.9-spectral-cube-0.5.0/lib/python3.9/site-packages/spectral_cube/__init__.py", line 7, in <module>
    from .spectral_cube import (SpectralCube, VaryingResolutionSpectralCube)
  File "/nix/store/1iv6c5qdq11l80w4dhnb8d5qm9rvqjhv-python3.9-spectral-cube-0.5.0/lib/python3.9/site-packages/spectral_cube/spectral_cube.py", line 16, in <module>
    import six
ModuleNotFoundError: No module named 'six'
```
### Expected behavior
The module should import without error.

### Additional context
When `six` is added to shell, the import fails with another error:
```py
  File "/nix/store/1iv6c5qdq11l80w4dhnb8d5qm9rvqjhv-python3.9-spectral-cube-0.5.0/lib/python3.9/site-packages/spectral_cube/spectral_cube.py", line 18, in <module>
    import dask.array as da
ModuleNotFoundError: No module named 'dask'
```
so both `six` and `dask` should be added.

### Notify maintainers

Myself :-)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136294
