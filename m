From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: django is causing diskcache to be disabled in Python
Date: Tue, 18 Aug 2020 02:39:56 +0000
Message-ID: <95725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95725
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

On master for this derivation: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/diskcache/default.nix

If you try to build it:
```
nix-repl ./default.nix
:b pkgs.python3Packages.diskcache
```
It complains about.
```
error: diskcache-4.1.0 not supported for interpreter python3.8
```
This doesn't make sense.

In particular the line that causes this is: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/diskcache/default.nix#L31

It disables the packages if the django version is at least 2.0.

Now the current django version is in fact 2.2.14.

Trying to build without the disabled gives us:
```
nix-repl> :b pkgs.python3Packages.diskcache
builder for '/nix/store/gir31jm96lqki917kl94yfaq7p1d3ah3-python3.8-diskcache-4.1.0.drv' failed with exit code 1; last 10 log lines:
  __________________ ERROR collecting tests/test_djangocache.py __________________
  ImportError while importing test module '/build/source/tests/test_djangocache.py'.
  Hint: make sure your test modules/packages have valid Python names.
  Traceback:
  tests/test_djangocache.py:38: in <module>
      from django.test import (
  E   ImportError: cannot import name 'mock' from 'django.test' (/nix/store/gjbcgjww9nx7cp018can0g7ddmkcmhgd-python3.8-Django-2.2.14/lib/python3.8/site-packages/django/test/__init__.py)
  =========================== short test summary info ============================
  ERROR tests/test_djangocache.py
  ========================= 180 passed, 1 error in 8.90s =========================
[0 built (1 failed), 13 copied (27.1 MiB), 4.5 MiB DL]
error: build of '/nix/store/gir31jm96lqki917kl94yfaq7p1d3ah3-python3.8-diskcache-4.1.0.drv' failed
```
Therefore I believe it is important to override the `pytest-django` package that is passed in to use `django_1_11`. So that way diskcache continues to work in the latest python.

This may be affecting other packages that also rely on django.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95725
