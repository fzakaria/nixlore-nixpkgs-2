From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datasets: 2.6.1 -> 2.9.0
Date: Thu, 16 Feb 2023 18:44:17 +0000
Message-ID: <216663.c1433556521@nixpkgs.nixlore.dev>
In-Reply-To: <216663@nixpkgs.nixlore.dev>
References: <216663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216663#issuecomment-1433556521
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested whisper and got an error. It does work in master.
```
[nix-shell:~/.cache/nixpkgs-review/pr-216663]$ ./results/openai-whisper/bin/whisper
Traceback (most recent call last):
  File "/nix/store/1g6bf72d5gna2kz1s1jqb5h8a8bpd9ac-python3.11-numpy-1.23.5/lib/python3.11/site-packages/numpy/core/__init__.py", line 23, in <module>
    from . import multiarray
  File "/nix/store/1g6bf72d5gna2kz1s1jqb5h8a8bpd9ac-python3.11-numpy-1.23.5/lib/python3.11/site-packages/numpy/core/multiarray.py", line 10, in <module>
    from . import overrides
  File "/nix/store/1g6bf72d5gna2kz1s1jqb5h8a8bpd9ac-python3.11-numpy-1.23.5/lib/python3.11/site-packages/numpy/core/overrides.py", line 6, in <module>
    from numpy.core._multiarray_umath import (
ModuleNotFoundError: No module named 'numpy.core._multiarray_umath'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/vknljf8gzxhh7xl4aarq0qzckl927msg-python3.10-whisper-20230124/bin/.whisper-wrapped", line 6, in <module>
    from whisper.transcribe import cli
  File "/nix/store/vknljf8gzxhh7xl4aarq0qzckl927msg-python3.10-whisper-20230124/lib/python3.10/site-packages/whisper/__init__.py", line 8, in <module>
    import torch
  File "/nix/store/lm94ilqm99blscrsyfx2kvbs5ja4qvxj-python3.10-torch-1.13.1/lib/python3.10/site-packages/torch/__init__.py", line 676, in <module>
    from .storage import _StorageBase, TypedStorage, _LegacyStorage, UntypedStorage
  File "/nix/store/lm94ilqm99blscrsyfx2kvbs5ja4qvxj-python3.10-torch-1.13.1/lib/python3.10/site-packages/torch/storage.py", line 11, in <module>
    import numpy as np
  File "/nix/store/1g6bf72d5gna2kz1s1jqb5h8a8bpd9ac-python3.11-numpy-1.23.5/lib/python3.11/site-packages/numpy/__init__.py", line 140, in <module>
    from . import core
  File "/nix/store/1g6bf72d5gna2kz1s1jqb5h8a8bpd9ac-python3.11-numpy-1.23.5/lib/python3.11/site-packages/numpy/core/__init__.py", line 49, in <module>
    raise ImportError(msg)
ImportError: 

IMPORTANT: PLEASE READ THIS FOR ADVICE ON HOW TO SOLVE THIS ISSUE!

Importing the numpy C-extensions failed. This error can happen for
many reasons, often due to issues with your setup or how NumPy was
installed.

We have compiled some common reasons and troubleshooting tips at:

    https://numpy.org/devdocs/user/troubleshooting-importerror.html

Please note and check the following:

  * The Python version is: Python3.10 from "/nix/store/0pyymzxf7n0fzpaqnvwv92ab72v3jq8d-python3-3.10.9/bin/python3.10"
  * The NumPy version is: "1.23.5"

and make sure that they are the versions you expect.
Please carefully study the documentation linked above for further help.

Original error was: No module named 'numpy.core._multiarray_umath'
```
Looks like Python 3.10 and 3.11 is mixed up there somehow.

I get the same issue when build from previous commit (63b5955814db30d2e2ff7157aaa5665b502ed2f4), so not caused by this change.

The packages

- python310Packages.dalle-mini
- python310Packages.spacy-transformers
- python310Packages.shap

also fail on master, so no blocker
