From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pdb2pqr: init at 3.6.1
Date: Wed, 10 May 2023 23:12:02 +0000
Message-ID: <231095.c1542921767@nixpkgs.nixlore.dev>
In-Reply-To: <231095@nixpkgs.nixlore.dev>
References: <231095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231095#issuecomment-1542921767
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to run the binary I get
```
./results/pdb2pqr/bin/pdb2pqr
Traceback (most recent call last):
  File "/nix/store/p5fq0dgsla9m3y938dyx0yw1nch44163-python3.11-numpy-1.24.2/lib/python3.11/site-packages/numpy/core/__init__.py", line 23, in <module>
    from . import multiarray
  File "/nix/store/p5fq0dgsla9m3y938dyx0yw1nch44163-python3.11-numpy-1.24.2/lib/python3.11/site-packages/numpy/core/multiarray.py", line 10, in <module>
    from . import overrides
  File "/nix/store/p5fq0dgsla9m3y938dyx0yw1nch44163-python3.11-numpy-1.24.2/lib/python3.11/site-packages/numpy/core/overrides.py", line 6, in <module>
    from numpy.core._multiarray_umath import (
ModuleNotFoundError: No module named 'numpy.core._multiarray_umath'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/b8acc3hrq1f7mqmm9qbpljsb2vh6nbjb-python3.10-pdb2pqr-3.6.1/bin/.pdb2pqr-wrapped", line 6, in <module>
    from pdb2pqr.main import main
  File "/nix/store/m9p5ffig3p6m64zrkszlzykdgli4awsb-python3.11-pdb2pqr-3.6.1/lib/python3.11/site-packages/pdb2pqr/__init__.py", line 10, in <module>
    from .main import main
  File "/nix/store/m9p5ffig3p6m64zrkszlzykdgli4awsb-python3.11-pdb2pqr-3.6.1/lib/python3.11/site-packages/pdb2pqr/main.py", line 20, in <module>
    from . import aa
  File "/nix/store/m9p5ffig3p6m64zrkszlzykdgli4awsb-python3.11-pdb2pqr-3.6.1/lib/python3.11/site-packages/pdb2pqr/aa.py", line 9, in <module>
    from . import residue
  File "/nix/store/m9p5ffig3p6m64zrkszlzykdgli4awsb-python3.11-pdb2pqr-3.6.1/lib/python3.11/site-packages/pdb2pqr/residue.py", line 9, in <module>
    from . import utilities as util
  File "/nix/store/m9p5ffig3p6m64zrkszlzykdgli4awsb-python3.11-pdb2pqr-3.6.1/lib/python3.11/site-packages/pdb2pqr/utilities.py", line 17, in <module>
    import numpy as np
  File "/nix/store/p5fq0dgsla9m3y938dyx0yw1nch44163-python3.11-numpy-1.24.2/lib/python3.11/site-packages/numpy/__init__.py", line 141, in <module>
    from . import core
  File "/nix/store/p5fq0dgsla9m3y938dyx0yw1nch44163-python3.11-numpy-1.24.2/lib/python3.11/site-packages/numpy/core/__init__.py", line 49, in <module>
    raise ImportError(msg)
ImportError: 

IMPORTANT: PLEASE READ THIS FOR ADVICE ON HOW TO SOLVE THIS ISSUE!

Importing the numpy C-extensions failed. This error can happen for
many reasons, often due to issues with your setup or how NumPy was
installed.

We have compiled some common reasons and troubleshooting tips at:

    https://numpy.org/devdocs/user/troubleshooting-importerror.html

Please note and check the following:

  * The Python version is: Python3.10 from "/nix/store/ysd0w2ffcn21snv39770gna78wcf524j-python3-3.10.11/bin/python3.10"
  * The NumPy version is: "1.24.2"

and make sure that they are the versions you expect.
Please carefully study the documentation linked above for further help.

Original error was: No module named 'numpy.core._multiarray_umath'
```
Is this intended?
