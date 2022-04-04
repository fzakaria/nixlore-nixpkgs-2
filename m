From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building Python 2 packages with Meson might fail
Date: Mon, 04 Apr 2022 18:18:29 +0000
Message-ID: <167216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167216
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `python2.pkgs.pycairo`, which is transitively depended on by GIMP, is failing on `staging-next` due to Meson crashing in configure step:
```python-traceback
Traceback (most recent call last):
  File "/nix/store/xp66zc4w184hwipy6zljah1mzk7dprqg-meson-0.61.2/bin/meson", line 6, in <module>
    from mesonbuild.mesonmain import main
  File "/nix/store/xp66zc4w184hwipy6zljah1mzk7dprqg-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/mesonmain.py", line 27, in <module>
    from . import mesonlib
  File "/nix/store/xp66zc4w184hwipy6zljah1mzk7dprqg-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/mesonlib/__init__.py", line 21, in <module>
    from .universal import *
  File "/nix/store/xp66zc4w184hwipy6zljah1mzk7dprqg-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/mesonlib/universal.py", line 28, in <module>
    import typing as T
  File "/nix/store/sgk7zd1sqax5gh9avijwp3k7h8451b1g-python2.7-typing-3.10.0.0/lib/python2.7/site-packages/typing.py", line 782, in <module>
    AnyStr = TypeVar('AnyStr', bytes, unicode)
NameError: name 'unicode' is not defined
```
https://hydra.nixos.org/build/171372612/nixlog/31

It appears that Meson (a Python 3 app) is picking up `python2.pkgs.typing` from a transitive dependency in `checkInputs` (likely introduced in https://github.com/NixOS/nixpkgs/commit/58f636511e753e04ff07d43dc54bfbeec086e305), and we were just lucky that we did not encounter this sooner (thanks to Meson being largely self-contained).

cc @jonringer @FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167216
