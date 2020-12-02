From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] samba: 4.12.6 -> 4.13.3
Date: Wed, 02 Dec 2020 10:03:13 +0000
Message-ID: <105486.c737126336@nixpkgs.nixlore.dev>
In-Reply-To: <105486@nixpkgs.nixlore.dev>
References: <105486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105486#issuecomment-737126336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it builds except that the tests for python38Packages.pysmbc fail with:
```
======================================================================
ERROR: tests.test_auth (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: tests.test_auth
Traceback (most recent call last):
  File "/nix/store/px24kgsz8wpnfs0zv5zg28l66myzw3ki-python3-3.8.6/lib/python3.8/unittest/loader.py", line 436, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/px24kgsz8wpnfs0zv5zg28l66myzw3ki-python3-3.8.6/lib/python3.8/unittest/loader.py", line 377, in _get_module_from_name
    __import__(name)
  File "/private/tmp/nix-build-python3.8-pysmbc-1.0.23.drv-0/pysmbc-1.0.23/tests/test_auth.py", line 1, in <module>
    import smbc
  File "/private/tmp/nix-build-python3.8-pysmbc-1.0.23.drv-0/pysmbc-1.0.23/smbc/__init__.py", line 2, in <module>
    from _smbc import *
ImportError: dlopen(/private/tmp/nix-build-python3.8-pysmbc-1.0.23.drv-0/pysmbc-1.0.23/_smbc.cpython-38-darwin.so, 2): Library not loaded: /private/tmp/nix-build-samba-4.13.2.drv-0/samba-4.13.2/bin/default/librpc/libndr.dylib
  Referenced from: /nix/store/gg3h25q5bsy6nsyg3w5akq6ijl5wc6al-samba-4.13.2/lib/libsmbclient.0.6.0.dylib
  Reason: image not found
```
Do you know if this could be an issue with samba or is this one with pysmbc?
