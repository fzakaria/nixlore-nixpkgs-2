From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyrr: 0.10.3 -> unstable-2022-07-22
Date: Fri, 24 Mar 2023 18:42:50 +0000
Message-ID: <221879.c1483256945@nixpkgs.nixlore.dev>
In-Reply-To: <221879@nixpkgs.nixlore.dev>
References: <221879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221879#issuecomment-1483256945
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Friture seems to explode on runtime on https://github.com/NixOS/nixpkgs/commit/9af5c719fa2653e40201bd63e9b158c7669e934b (very recent master) now:

<pre>
Unhandled exception: Traceback (most recent call last):
  File "/nix/store/hwrvr28a6h6b22sghfd27hns45yk015y-python3.11-numpy-1.24.2/lib/python3.11/site-packages/numpy/core/__init__.py", line 23, in <module>
    from . import multiarray
  File "/nix/store/hwrvr28a6h6b22sghfd27hns45yk015y-python3.11-numpy-1.24.2/lib/python3.11/site-packages/numpy/core/multiarray.py", line 10, in <module>
    from . import overrides
  File "/nix/store/hwrvr28a6h6b22sghfd27hns45yk015y-python3.11-numpy-1.24.2/lib/python3.11/site-packages/numpy/core/overrides.py", line 6, in <module>
    from numpy.core._multiarray_umath import (
ModuleNotFoundError: No module named 'numpy.core._multiarray_umath'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/xpw3in80j6x3v20a7ilfrs6srfx5qjfi-friture-0.49/bin/.friture-wrapped", line 9, in <module>
    from friture.analyzer import main
  File "/nix/store/xpw3in80j6x3v20a7ilfrs6srfx5qjfi-friture-0.49/lib/python3.9/site-packages/friture/analyzer.py", line 39, in <module>
    from friture.about import About_Dialog  # About dialog
  File "/nix/store/xpw3in80j6x3v20a7ilfrs6srfx5qjfi-friture-0.49/lib/python3.9/site-packages/friture/about.py", line 23, in <module>
    import numpy
  File "/nix/store/hwrvr28a6h6b22sghfd27hns45yk015y-python3.11-numpy-1.24.2/lib/python3.11/site-packages/numpy/__init__.py", line 141, in <module>
    from . import core
  File "/nix/store/hwrvr28a6h6b22sghfd27hns45yk015y-python3.11-numpy-1.24.2/lib/python3.11/site-packages/numpy/core/__init__.py", line 49, in <module>
    raise ImportError(msg)
ImportError:

IMPORTANT: PLEASE READ THIS FOR ADVICE ON HOW TO SOLVE THIS ISSUE!

Importing the numpy C-extensions failed. This error can happen for
many reasons, often due to issues with your setup or how NumPy was
installed.

We have compiled some common reasons and troubleshooting tips at:

    https://numpy.org/devdocs/user/troubleshooting-importerror.html

Please note and check the following:

  * The Python version is: Python3.9 from "/nix/store/93x6crjd9rcdi12cqv1am8mym3iyq424-python3-3.9.16/bin/python3.9"
  * The NumPy version is: "1.24.2"

and make sure that they are the versions you expect.
Please carefully study the documentation linked above for further help.

Original error was: No module named 'numpy.core._multiarray_umath'
</pre>

The stack trace doesn't indicate this is related to pyrr though, and manually rebasing and running directly from the store `./result` link from `nix-build` seems to avoid this failure. I think it's okay.
