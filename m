From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.bx-python: 0.8.13 -> 0.9.0
Date: Fri, 09 Sep 2022 08:22:07 +0000
Message-ID: <190395.c1241661415@nixpkgs.nixlore.dev>
In-Reply-To: <190395@nixpkgs.nixlore.dev>
References: <190395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190395#issuecomment-1241661415
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependency tebreak seems to fail but this might not be related with this module update
```

[nix-shell:~/.cache/nixpkgs-review/pr-190395]$ ./results/tebreak/bin/tebreak 
Traceback (most recent call last):
  File "/nix/store/grmv12kff820jybw8n1839dhyw3b13l2-python3.9-numpy-1.23.1/lib/python3.9/site-packages/numpy/core/__init__.py", line 23, in <module>
    from . import multiarray
  File "/nix/store/grmv12kff820jybw8n1839dhyw3b13l2-python3.9-numpy-1.23.1/lib/python3.9/site-packages/numpy/core/multiarray.py", line 10, in <module>
    from . import overrides
  File "/nix/store/grmv12kff820jybw8n1839dhyw3b13l2-python3.9-numpy-1.23.1/lib/python3.9/site-packages/numpy/core/overrides.py", line 6, in <module>
    from numpy.core._multiarray_umath import (
ModuleNotFoundError: No module named 'numpy.core._multiarray_umath'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/dknawd5c45mrffwy4sqni0liirbj0rqm-tebreak-1.1/bin/.tebreak-wrapped", line 20, in <module>
    import numpy as np
  File "/nix/store/grmv12kff820jybw8n1839dhyw3b13l2-python3.9-numpy-1.23.1/lib/python3.9/site-packages/numpy/__init__.py", line 140, in <module>
    from . import core
  File "/nix/store/grmv12kff820jybw8n1839dhyw3b13l2-python3.9-numpy-1.23.1/lib/python3.9/site-packages/numpy/core/__init__.py", line 49, in <module>
    raise ImportError(msg)
ImportError: 

IMPORTANT: PLEASE READ THIS FOR ADVICE ON HOW TO SOLVE THIS ISSUE!

Importing the numpy C-extensions failed. This error can happen for
many reasons, often due to issues with your setup or how NumPy was
installed.

We have compiled some common reasons and troubleshooting tips at:

    https://numpy.org/devdocs/user/troubleshooting-importerror.html

Please note and check the following:

  * The Python version is: Python3.10 from "/nix/store/c1vb2z3c64i0sd92iz7fv0lb720qcvhb-python3-3.10.6/bin/python3.10"
  * The NumPy version is: "1.23.1"

and make sure that they are the versions you expect.
Please carefully study the documentation linked above for further help.

Original error was: No module named 'numpy.core._multiarray_umath'
```@jbedo
