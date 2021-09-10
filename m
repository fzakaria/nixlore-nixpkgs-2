From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager: patch path of pkill binary
Date: Fri, 10 Sep 2021 11:56:26 +0000
Message-ID: <137264.r751331543@nixpkgs.nixlore.dev>
In-Reply-To: <137264@nixpkgs.nixlore.dev>
References: <137264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137264#pullrequestreview-751331543
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on nixos-21.05-x86_64 and fails with
```
Traceback (most recent call last):
  File "/nix/store/6b7rcb40vgmb6dsanv9kf7hrk1s4gmvc-python3.8-pyscard-2.0.0/lib/python3.8/site-packages/smartcard/scard/scard.py", line 116, in swig_import_helper
    return importlib.import_module(mname)
  File "/nix/store/1g54cwl6m78rgrqsnn1pp29dbvldpvsd-python3-3.9.6/lib/python3.9/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1030, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1007, in _find_and_load
  File "<frozen importlib._bootstrap>", line 984, in _find_and_load_unlocked
ModuleNotFoundError: No module named 'smartcard.scard._scard'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/4nzvk0s79gbfyq32wdi8q4c3g5ghk33b-python3.9-yubikey-manager-4.0.5/bin/.ykman-wrapped", line 6, in <module>
    from ykman.cli.__main__ import main
  File "/nix/store/2dqm340p0zqzdvbl7hmdp6cf7qjw0rw9-python3.8-yubikey-manager-4.0.1/lib/python3.8/site-packages/ykman/__init__.py", line 29, in <module>
    from .device import (  # noqa
  File "/nix/store/2dqm340p0zqzdvbl7hmdp6cf7qjw0rw9-python3.8-yubikey-manager-4.0.1/lib/python3.8/site-packages/ykman/device.py", line 53, in <module>
    from .pcsc import list_devices as _list_ccid_devices
  File "/nix/store/2dqm340p0zqzdvbl7hmdp6cf7qjw0rw9-python3.8-yubikey-manager-4.0.1/lib/python3.8/site-packages/ykman/pcsc/__init__.py", line 33, in <module>
    from smartcard import System
  File "/nix/store/6b7rcb40vgmb6dsanv9kf7hrk1s4gmvc-python3.8-pyscard-2.0.0/lib/python3.8/site-packages/smartcard/__init__.py", line 29, in <module>
    from smartcard.System import listReaders
  File "/nix/store/6b7rcb40vgmb6dsanv9kf7hrk1s4gmvc-python3.8-pyscard-2.0.0/lib/python3.8/site-packages/smartcard/System.py", line 28, in <module>
    import smartcard.reader.ReaderFactory
  File "/nix/store/6b7rcb40vgmb6dsanv9kf7hrk1s4gmvc-python3.8-pyscard-2.0.0/lib/python3.8/site-packages/smartcard/reader/ReaderFactory.py", line 34, in <module>
    from smartcard.pcsc.PCSCReader import PCSCReader
  File "/nix/store/6b7rcb40vgmb6dsanv9kf7hrk1s4gmvc-python3.8-pyscard-2.0.0/lib/python3.8/site-packages/smartcard/pcsc/PCSCReader.py", line 28, in <module>
    from smartcard.pcsc.PCSCContext import PCSCContext
  File "/nix/store/6b7rcb40vgmb6dsanv9kf7hrk1s4gmvc-python3.8-pyscard-2.0.0/lib/python3.8/site-packages/smartcard/pcsc/PCSCContext.py", line 27, in <module>
    from smartcard.scard import *
  File "/nix/store/6b7rcb40vgmb6dsanv9kf7hrk1s4gmvc-python3.8-pyscard-2.0.0/lib/python3.8/site-packages/smartcard/scard/__init__.py", line 1, in <module>
    from smartcard.scard.scard import *
  File "/nix/store/6b7rcb40vgmb6dsanv9kf7hrk1s4gmvc-python3.8-pyscard-2.0.0/lib/python3.8/site-packages/smartcard/scard/scard.py", line 119, in <module>
    _scard = swig_import_helper()
  File "/nix/store/6b7rcb40vgmb6dsanv9kf7hrk1s4gmvc-python3.8-pyscard-2.0.0/lib/python3.8/site-packages/smartcard/scard/scard.py", line 118, in swig_import_helper
    return importlib.import_module('_scard')
  File "/nix/store/1g54cwl6m78rgrqsnn1pp29dbvldpvsd-python3-3.9.6/lib/python3.9/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
ModuleNotFoundError: No module named '_scard'
```
EDIT:
Turns out I was already in a nix-shell with yubikey-manager which broke my test.
