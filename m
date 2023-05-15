From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kneed: init at 0.8.3
Date: Mon, 15 May 2023 22:51:57 +0000
Message-ID: <232086.c1548719047@nixpkgs.nixlore.dev>
In-Reply-To: <232086@nixpkgs.nixlore.dev>
References: <232086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232086#issuecomment-1548719047
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to import the kneed fails :(
```
[nix-shell:~/.cache/nixpkgs-review/pr-232086]$ python3
Python 3.10.11 (main, Apr  4 2023, 22:10:32) [GCC 12.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import kneed
Traceback (most recent call last):
  File "/nix/store/yj4zv3jnklkmmwzmv72iqvfpnspkwk2k-python3.11-numpy-1.24.2/lib/python3.11/site-packages/numpy/core/__init__.py", line 23, in <module>
    from . import multiarray
  File "/nix/store/yj4zv3jnklkmmwzmv72iqvfpnspkwk2k-python3.11-numpy-1.24.2/lib/python3.11/site-packages/numpy/core/multiarray.py", line 10, in <module>
    from . import overrides
  File "/nix/store/yj4zv3jnklkmmwzmv72iqvfpnspkwk2k-python3.11-numpy-1.24.2/lib/python3.11/site-packages/numpy/core/overrides.py", line 6, in <module>
    from numpy.core._multiarray_umath import (
ModuleNotFoundError: No module named 'numpy.core._multiarray_umath'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/awh1zkxvn3xv3s7ax5m1smj45cy5pp4m-python3.11-kneed-0.8.3/lib/python3.11/site-packages/kneed/__init__.py", line 1, in <module>
    from .data_generator import DataGenerator
  File "/nix/store/awh1zkxvn3xv3s7ax5m1smj45cy5pp4m-python3.11-kneed-0.8.3/lib/python3.11/site-packages/kneed/data_generator.py", line 1, in <module>
    import numpy as np
  File "/nix/store/yj4zv3jnklkmmwzmv72iqvfpnspkwk2k-python3.11-numpy-1.24.2/lib/python3.11/site-packages/numpy/__init__.py", line 141, in <module>
    from . import core
  File "/nix/store/yj4zv3jnklkmmwzmv72iqvfpnspkwk2k-python3.11-numpy-1.24.2/lib/python3.11/site-packages/numpy/core/__init__.py", line 49, in <module>
    raise ImportError(msg)
ImportError: 

IMPORTANT: PLEASE READ THIS FOR ADVICE ON HOW TO SOLVE THIS ISSUE!

Importing the numpy C-extensions failed. This error can happen for
many reasons, often due to issues with your setup or how NumPy was
installed.

We have compiled some common reasons and troubleshooting tips at:

    https://numpy.org/devdocs/user/troubleshooting-importerror.html

Please note and check the following:

  * The Python version is: Python3.10 from "/nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/bin/python3"
  * The NumPy version is: "1.24.2"

and make sure that they are the versions you expect.
Please carefully study the documentation linked above for further help.

Original error was: No module named 'numpy.core._multiarray_umath'
```
