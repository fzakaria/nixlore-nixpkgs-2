From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Tue, 24 May 2022 20:29:29 +0000
Message-ID: <120479.c1136400815@nixpkgs.nixlore.dev>
In-Reply-To: <120479@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#issuecomment-1136400815
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There still is the issue remaining that you cannot run `results/bin/manim` in nixpkgs-review shell. It fails with:
```
foo@bar .cache/nixpkgs-review/pr-120479-23 via ❄ impure shell (review-shell)
$ manim
Traceback (most recent call last):
  File "/nix/store/i3prvnmnqz7znxmm46vfbq1zggzjqdd3-python3.10-numpy-1.21.5/lib/python3.10/site-packages/numpy/core/__init__.py", line 22, in <module>
    from . import multiarray
  File "/nix/store/i3prvnmnqz7znxmm46vfbq1zggzjqdd3-python3.10-numpy-1.21.5/lib/python3.10/site-packages/numpy/core/multiarray.py", line 12, in <module>
    from . import overrides
  File "/nix/store/i3prvnmnqz7znxmm46vfbq1zggzjqdd3-python3.10-numpy-1.21.5/lib/python3.10/site-packages/numpy/core/overrides.py", line 7, in <module>
    from numpy.core._multiarray_umath import (
ModuleNotFoundError: No module named 'numpy.core._multiarray_umath'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/31bafgcaplh5jdm3w273pq09s5vkmqhn-manim-0.15.2/bin/.manim-wrapped", line 6, in <module>
    from manim.__main__ import main
  File "/nix/store/31bafgcaplh5jdm3w273pq09s5vkmqhn-manim-0.15.2/lib/python3.9/site-packages/manim/__init__.py", line 15, in <module>
    from ._config import *
  File "/nix/store/31bafgcaplh5jdm3w273pq09s5vkmqhn-manim-0.15.2/lib/python3.9/site-packages/manim/_config/__init__.py", line 10, in <module>
    from .utils import ManimConfig, ManimFrame, make_config_parser
  File "/nix/store/31bafgcaplh5jdm3w273pq09s5vkmqhn-manim-0.15.2/lib/python3.9/site-packages/manim/_config/utils.py", line 27, in <module>
    import numpy as np
  File "/nix/store/i3prvnmnqz7znxmm46vfbq1zggzjqdd3-python3.10-numpy-1.21.5/lib/python3.10/site-packages/numpy/__init__.py", line 150, in <module>
    from . import core
  File "/nix/store/i3prvnmnqz7znxmm46vfbq1zggzjqdd3-python3.10-numpy-1.21.5/lib/python3.10/site-packages/numpy/core/__init__.py", line 48, in <module>
    raise ImportError(msg)
ImportError:

IMPORTANT: PLEASE READ THIS FOR ADVICE ON HOW TO SOLVE THIS ISSUE!

Importing the numpy C-extensions failed. This error can happen for
many reasons, often due to issues with your setup or how NumPy was
installed.

We have compiled some common reasons and troubleshooting tips at:

    https://numpy.org/devdocs/user/troubleshooting-importerror.html

Please note and check the following:

  * The Python version is: Python3.9 from "/nix/store/vzqny68wq33dcg4hkdala51n5vqhpnwc-python3-3.9.12/bin/python3.9"
  * The NumPy version is: "1.21.5"

and make sure that they are the versions you expect.
Please carefully study the documentation linked above for further help.

Original error was: No module named 'numpy.core._multiarray_umath'
```
On the other hand it runs happily when you build it normally... i don't understand how the first error message comes from python3.10 but the latter one from python3.9.

Could it be possible that it is a problem that we have both python3.10 and python3.9 versions of Packages available and they somehow get mixed up? also checked the wrapped "binaries" in `results/manim/bin`. They are solely wrapped around python3.9. So i don't understand where the python3.10 in the first error message comes from.
