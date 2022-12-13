From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skorch: 0.11.0 -> 0.12.1; unbreak
Date: Tue, 13 Dec 2022 17:23:25 +0000
Message-ID: <205724.c1349159242@nixpkgs.nixlore.dev>
In-Reply-To: <205724@nixpkgs.nixlore.dev>
References: <205724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205724#issuecomment-1349159242
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a known issue importing Python packages inside the nixpkgs-review
shell which has built both Python 3.9 and 3.10 packages.

On Tuesday, 13 December 2022, Matt Melling ***@***.***> wrote:

> Builds fine (see above), but fails when I try to import the package:
>
> ~/.cache/nixpkgs-review/pr-205724-1/results/python310Packages.skorch/lib/python3.10/site-packages$ python -m skorch
> Traceback (most recent call last):
>   File "/nix/store/kph267nv0zvbgsgsvkz2a4ic5mgzc4cw-python3.9-numpy-1.23.3/lib/python3.9/site-packages/numpy/core/__init__.py", line 23, in <module>
>     from . import multiarray
>   File "/nix/store/kph267nv0zvbgsgsvkz2a4ic5mgzc4cw-python3.9-numpy-1.23.3/lib/python3.9/site-packages/numpy/core/multiarray.py", line 10, in <module>
>     from . import overrides
>   File "/nix/store/kph267nv0zvbgsgsvkz2a4ic5mgzc4cw-python3.9-numpy-1.23.3/lib/python3.9/site-packages/numpy/core/overrides.py", line 6, in <module>
>     from numpy.core._multiarray_umath import (
> ModuleNotFoundError: No module named 'numpy.core._multiarray_umath'
>
> During handling of the above exception, another exception occurred:
>
> Traceback (most recent call last):
>   File "/nix/store/nzgqxw4d875pgl1lji8n3q82x3bf7ldi-python3-3.10.8/lib/python3.10/runpy.py", line 187, in _run_module_as_main
>     mod_name, mod_spec, code = _get_module_details(mod_name, _Error)
>   File "/nix/store/nzgqxw4d875pgl1lji8n3q82x3bf7ldi-python3-3.10.8/lib/python3.10/runpy.py", line 146, in _get_module_details
>     return _get_module_details(pkg_main_name, error)
>   File "/nix/store/nzgqxw4d875pgl1lji8n3q82x3bf7ldi-python3-3.10.8/lib/python3.10/runpy.py", line 110, in _get_module_details
>     __import__(pkg_name)
>   File "/nix/store/932p8zd4sw2m0k2lb49z953wgps77aqn-python3.10-skorch-0.12.1/lib/python3.10/site-packages/skorch/__init__.py", line 9, in <module>
>     from .history import History
>   File "/nix/store/932p8zd4sw2m0k2lb49z953wgps77aqn-python3.10-skorch-0.12.1/lib/python3.10/site-packages/skorch/history.py", line 5, in <module>
>     from skorch.utils import open_file_like
>   File "/nix/store/932p8zd4sw2m0k2lb49z953wgps77aqn-python3.10-skorch-0.12.1/lib/python3.10/site-packages/skorch/utils.py", line 16, in <module>
>     import numpy as np
>   File "/nix/store/kph267nv0zvbgsgsvkz2a4ic5mgzc4cw-python3.9-numpy-1.23.3/lib/python3.9/site-packages/numpy/__init__.py", line 140, in <module>
>     from . import core
>   File "/nix/store/kph267nv0zvbgsgsvkz2a4ic5mgzc4cw-python3.9-numpy-1.23.3/lib/python3.9/site-packages/numpy/core/__init__.py", line 49, in <module>
>     raise ImportError(msg)
> ImportError:
>
> IMPORTANT: PLEASE READ THIS FOR ADVICE ON HOW TO SOLVE THIS ISSUE!
>
> Importing the numpy C-extensions failed. This error can happen for
> many reasons, often due to issues with your setup or how NumPy was
> installed.
>
> We have compiled some common reasons and troubleshooting tips at:
>
>     https://numpy.org/devdocs/user/troubleshooting-importerror.html
>
> Please note and check the following:
>
>   * The Python version is: Python3.10 from "/nix/store/nzgqxw4d875pgl1lji8n3q82x3bf7ldi-python3-3.10.8/bin/python"
>   * The NumPy version is: "1.23.3"
>
> and make sure that they are the versions you expect.
> Please carefully study the documentation linked above for further help.
>
> Original error was: No module named 'numpy.core._multiarray_umath'
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/205724#issuecomment-1349101591>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AABICNBCSZWFDWILJR46CWLWNCVFFANCNFSM6AAAAAAS3RWW3U>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
