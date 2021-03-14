From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyopencl is not working. undefined symbol: clSetProgramSpecializationConstant
Date: Sun, 14 Mar 2021 00:58:26 +0000
Message-ID: <116266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116266
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When trying to use `pyopencl` the import within python fails with an undefined symbol error.

**To Reproduce**
Steps to reproduce the behavior:
1. import `pyopencl`: `nix-shell -p python38 python38Packages.pyopencl --run 'python -c "import pyopencl"'`
2. See error:
```
λ nix-shell -p python38 python38Packages.pyopencl --run 'python -c "import pyopencl"'
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/smwbd0v5m2nj4dfq24hv7117a4hh5al7-python3.8-pyopencl-2020.3.1/lib/python3.8/site-packages/pyopencl/__init__.py", line 29, in <module>
    import pyopencl.cltypes  # noqa: F401
  File "/nix/store/smwbd0v5m2nj4dfq24hv7117a4hh5al7-python3.8-pyopencl-2020.3.1/lib/python3.8/site-packages/pyopencl/cltypes.py", line 22, in <module>
    from pyopencl.tools import get_or_register_dtype
  File "/nix/store/smwbd0v5m2nj4dfq24hv7117a4hh5al7-python3.8-pyopencl-2020.3.1/lib/python3.8/site-packages/pyopencl/tools.py", line 37, in <module>
    from pyopencl._cl import bitlog2  # noqa: F401
ImportError: /nix/store/smwbd0v5m2nj4dfq24hv7117a4hh5al7-python3.8-pyopencl-2020.3.1/lib/python3.8/site-packages/pyopencl/_cl.cpython-38-x86_64-linux-gnu.so: undefined symbol: clSetProgramSpecializationConstant
```
**Expected behavior**
I expect `pyopencl` to work.

**Notify maintainers**
@FRidh

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
λ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.8, NixOS, 21.03pre263901.68398d2dd50 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(rowan.goemans): `""`
 - channels(root): `"nixos-21.05pre271938.c7d0dbe094c, nixos-hardware, stable-20.09.3246.d4189f68fdb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116266
