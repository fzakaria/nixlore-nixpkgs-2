From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.numpy: 1.20.3 -> 1.21.1
Date: Thu, 05 Aug 2021 18:51:15 +0000
Message-ID: <132754.c893699426@nixpkgs.nixlore.dev>
In-Reply-To: <132754@nixpkgs.nixlore.dev>
References: <132754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132754#issuecomment-893699426
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on macos 10.15:
```
running install tests
/private/tmp/nix-build-python3.8-numpy-1.21.1.drv-0/numpy-1.21.1/dist /private/tmp/nix-build-python3.8-numpy-1.21.1.drv-0/numpy-1.21.1
Traceback (most recent call last):
  File "/nix/store/d1bchdjp93h7kxq8hlawllzc0kv7r3lg-python3.8-numpy-1.21.1/lib/python3.8/site-packages/numpy/core/__init__.py", line 22, in <module>
    from . import multiarray
  File "/nix/store/d1bchdjp93h7kxq8hlawllzc0kv7r3lg-python3.8-numpy-1.21.1/lib/python3.8/site-packages/numpy/core/multiarray.py", line 12, in <module>
    from . import overrides
  File "/nix/store/d1bchdjp93h7kxq8hlawllzc0kv7r3lg-python3.8-numpy-1.21.1/lib/python3.8/site-packages/numpy/core/overrides.py", line 7, in <module>
    from numpy.core._multiarray_umath import (
ImportError: dlopen(/nix/store/d1bchdjp93h7kxq8hlawllzc0kv7r3lg-python3.8-numpy-1.21.1/lib/python3.8/site-packages/numpy/core/_multiarray_umath.cpython-38-darwin.so, 2): Symbol not found: __cvtmask32_u32
  Referenced from: /nix/store/d1bchdjp93h7kxq8hlawllzc0kv7r3lg-python3.8-numpy-1.21.1/lib/python3.8/site-packages/numpy/core/_multiarray_umath.cpython-38-darwin.so
  Expected in: flat namespace
 in /nix/store/d1bchdjp93h7kxq8hlawllzc0kv7r3lg-python3.8-numpy-1.21.1/lib/python3.8/site-packages/numpy/core/_multiarray_umath.cpython-38-darwin.so

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/d1bchdjp93h7kxq8hlawllzc0kv7r3lg-python3.8-numpy-1.21.1/lib/python3.8/site-packages/numpy/__init__.py", line 150, in <module>
    from . import core
  File "/nix/store/d1bchdjp93h7kxq8hlawllzc0kv7r3lg-python3.8-numpy-1.21.1/lib/python3.8/site-packages/numpy/core/__init__.py", line 48, in <module>
    raise ImportError(msg)
ImportError:

IMPORTANT: PLEASE READ THIS FOR ADVICE ON HOW TO SOLVE THIS ISSUE!

Importing the numpy C-extensions failed. This error can happen for
many reasons, often due to issues with your setup or how NumPy was
installed.

We have compiled some common reasons and troubleshooting tips at:

    https://numpy.org/devdocs/user/troubleshooting-importerror.html

Please note and check the following:

  * The Python version is: Python3.8 from "/nix/store/vxgnw3468p06jb6n98wfsbiwz1q2xxhc-python3-3.8.11/bin/python3.8"
  * The NumPy version is: "1.21.1"

and make sure that they are the versions you expect.
Please carefully study the documentation linked above for further help.

Original error was: dlopen(/nix/store/d1bchdjp93h7kxq8hlawllzc0kv7r3lg-python3.8-numpy-1.21.1/lib/python3.8/site-packages/numpy/core/_multiarray_umath.cpython-38-darwin.so, 2): Symbol not found: __cvtmask32_u32
  Referenced from: /nix/store/d1bchdjp93h7kxq8hlawllzc0kv7r3lg-python3.8-numpy-1.21.1/lib/python3.8/site-packages/numpy/core/_multiarray_umath.cpython-38-darwin.so
  Expected in: flat namespace
 in /nix/store/d1bchdjp93h7kxq8hlawllzc0kv7r3lg-python3.8-numpy-1.21.1/lib/python3.8/site-packages/numpy/core/_multiarray_umath.cpython-38-darwin.so

builder for '/nix/store/9wybj7qjx1m9s6xgdkgd9ya0rvp0q2bq-python3.8-numpy-1.21.1.drv' failed with exit code 1
```
Short version: `Symbol not found: __cvtmask32_u32`

This was with a cherry-pick to master (could there be another commit in staging that fixes this though?)
