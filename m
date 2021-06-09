From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: termpdfpy is broken
Date: Wed, 09 Jun 2021 16:30:27 +0000
Message-ID: <126384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126384
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

termpdfpy unable to run due to missing symbol:
```
$ termpdf.py test.pdf 
Traceback (most recent call last):
  File "/nix/store/72fs82gv91m6d0119233lby6phms0bna-termpdf.py-2019-10-03/bin/.termpdf.py-wrapped", line 55, in <module>
    import fitz
  File "/nix/store/vys3h1vxw2ha9a7345w33q1p1rlslasv-python3.8-pymupdf-1.18.0/lib/python3.8/site-packages/fitz/__init__.py", line 3, in <module>
    from fitz.fitz import *
  File "/nix/store/vys3h1vxw2ha9a7345w33q1p1rlslasv-python3.8-pymupdf-1.18.0/lib/python3.8/site-packages/fitz/fitz.py", line 18, in <module>
    from . import _fitz
ImportError: /nix/store/vys3h1vxw2ha9a7345w33q1p1rlslasv-python3.8-pymupdf-1.18.0/lib/python3.8/site-packages/fitz/_fitz.cpython-38-x86_64-linux-gnu.so: undefined symbol: jpeg_resync_to_restart
```
It seems that others also faced this problem: [PyMuPDF#609](https://github.com/pymupdf/PyMuPDF/issues/609) but managed to fix it via running the [installation script](https://github.com/pymupdf/PyMuPDF/blob/master/installation/ubuntu/ubuntu_pymupdf.sh) which contains a specific line patching the MuPDF source before compilation:
```
# replace files in mupdf source
cp ../PyMuPDF/fitz/_config.h include/mupdf/fitz/config.h
```and it seems that there is no such modification here in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pymupdf/default.nix

I did not test this so I'm not sure if this is the cause of the problem, just trying to bring some relevant information.

**To Reproduce**
Steps to reproduce the behavior:
1. Install termpdfpy by `nix-env -iA termpdfpy`
2. Run it with any pdf: `termpdf.py test.pdf`
3. Check the error message

**Expected behavior**
Run successfully.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@teto

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.119, NixOS, 20.09.4242.cee3ca37c68 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(pca): `"home-manager-20.09, nixpkgs-20.09.4316.85ed11208f8, nixpkgs-unstable-21.11pre294396.3bc8e5cd23b"`
 - channels(root): `"nixos-20.09.4242.cee3ca37c68, nixpkgs-21.03pre243353.6d4b93323e7"`
 - nixpkgs: `/home/pca/.nix-defexpr/channels/nixpkgs
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126384
