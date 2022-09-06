From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pianotrans: init at 1.0
Date: Tue, 06 Sep 2022 13:18:24 +0000
Message-ID: <163568.c1238140149@nixpkgs.nixlore.dev>
In-Reply-To: <163568@nixpkgs.nixlore.dev>
References: <163568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163568#issuecomment-1238140149
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds, but starting the app I get:
```pytb
Exception in thread Thread-1 (worker):
Traceback (most recent call last):
  File "/nix/store/c1vb2z3c64i0sd92iz7fv0lb720qcvhb-python3-3.10.6/lib/python3.10/threading.py", line 1016, in _bootstrap_inner
    self.run()
  File "/nix/store/c1vb2z3c64i0sd92iz7fv0lb720qcvhb-python3-3.10.6/lib/python3.10/threading.py", line 953, in run
    self._target(*self._args, **self._kwargs)
  File "/nix/store/f8v3yk2wjz1j8z5a3hla813bb4chkw7q-pianotrans-1.0/lib/python3.10/site-packages/PianoTrans.py", line 26, in worker
    import torch
  File "/nix/store/gi7cwlz0rw0m8l424m9l5xgbpqxdl3gq-python3.9-torch-1.12.1/lib/python3.9/site-packages/torch/__init__.py", line 219, in <module>
    raise ImportError(textwrap.dedent('''
ImportError: Failed to load PyTorch C extensions:
    It appears that PyTorch has loaded the `torch/_C` folder
    of the PyTorch repository rather than the C extensions which
    are expected in the `torch._C` namespace. This can occur when
    using the `install` workflow. e.g.
        $ python setup.py install && python -c "import torch"

    This error can generally be solved using the `develop` workflow
        $ python setup.py develop && python -c "import torch"  # This should succeed
    or by running Python from a different directory.
```
Note that this does not happen when I create a python environment with torch locally:
```
❯ nix-shell -I nixpkgs=$(pwd) -p "python3.withPackages (py: [ py.torch ])"
this derivation will be built:
  /nix/store/nwgfh22ys4hchkg58r74a1i2whr7pkz1-python3-3.10.6-env.drv
this path will be fetched (0.00 MiB download, 0.01 MiB unpacked):
  /nix/store/0f9vs88prr9xm3warcy91b37mn6c7xg2-hook
copying path '/nix/store/0f9vs88prr9xm3warcy91b37mn6c7xg2-hook' from 'https://cache.nixos.org'...
building '/nix/store/nwgfh22ys4hchkg58r74a1i2whr7pkz1-python3-3.10.6-env.drv'...
created 384 symlinks in user environment
❯ python
Python 3.10.6 (main, Aug  1 2022, 20:38:21) [GCC 11.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from torch._C import _initExtension
>>> import torch._C as _C_for_compiled_check
>>> _C_for_compiled_check.__file__
'/nix/store/mdcmqm44nyydxrz1p5285z4khw9ksbbm-python3-3.10.6-env/lib/python3.10/site-packages/torch/_C.cpython-310-x86_64-linux-gnu.so'
>>> 
```
