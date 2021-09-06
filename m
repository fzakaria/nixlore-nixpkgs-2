From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.plyer: init at 2.0.0
Date: Mon, 06 Sep 2021 21:39:08 +0000
Message-ID: <136902.c913862312@nixpkgs.nixlore.dev>
In-Reply-To: <136902@nixpkgs.nixlore.dev>
References: <136902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136902#issuecomment-913862312
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail on macos 10.15:
```
Traceback (most recent call last):
  File "/private/tmp/nix-build-python3.8-plyer-2.0.0.drv-0/source/plyer/tests/common.py", line 53, in platform_import
    mod = __import__(module, fromlist='.')
  File "/private/tmp/nix-build-python3.8-plyer-2.0.0.drv-0/source/plyer/platforms/macosx/audio.py", line 3, in <module>
    from pyobjus import autoclass
ModuleNotFoundError: No module named 'pyobjus'
E.upower not found.upower not found....ioreg not found....system_profiler not found............{}
Traceback (most recent call last):
  File "/private/tmp/nix-build-python3.8-plyer-2.0.0.drv-0/source/plyer/tests/common.py", line 53, in platform_import
    mod = __import__(module, fromlist='.')
  File "/private/tmp/nix-build-python3.8-plyer-2.0.0.drv-0/source/plyer/platforms/macosx/screenshot.py", line 5, in <module>
    from plyer.platforms.macosx.storagepath import OSXStoragePath
  File "/private/tmp/nix-build-python3.8-plyer-2.0.0.drv-0/source/plyer/platforms/macosx/storagepath.py", line 7, in <module>
    from pyobjus import autoclass
ModuleNotFoundError: No module named 'pyobjus'
E.{}
Traceback (most recent call last):
  File "/private/tmp/nix-build-python3.8-plyer-2.0.0.drv-0/source/plyer/tests/common.py", line 53, in platform_import
    mod = __import__(module, fromlist='.')
  File "/private/tmp/nix-build-python3.8-plyer-2.0.0.drv-0/source/plyer/platforms/macosx/storagepath.py", line 7, in <module>
    from pyobjus import autoclass
ModuleNotFoundError: No module named 'pyobjus'
E.s..........
======================================================================
ERROR: test_audio_macosx (plyer.tests.test_audio.TestAudio)
Test macOS audio start, stop and play
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-python3.8-plyer-2.0.0.drv-0/source/plyer/tests/test_audio.py", line 40, in test_audio_macosx
    audio = platform_import(
  File "/private/tmp/nix-build-python3.8-plyer-2.0.0.drv-0/source/plyer/tests/common.py", line 61, in platform_import
    return mod
UnboundLocalError: local variable 'mod' referenced before assignment

======================================================================
ERROR: test_screenshot_screencapture (plyer.tests.test_screenshot.TestScreenshot)
Test mocked MacOS screencapture for plyer.screenshot.
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-python3.8-plyer-2.0.0.drv-0/source/plyer/tests/test_screenshot.py", line 90, in test_screenshot_screencapture
    scr = platform_import(
  File "/private/tmp/nix-build-python3.8-plyer-2.0.0.drv-0/source/plyer/tests/common.py", line 60, in platform_import
    mod.whereis_exe = whereis_exe
UnboundLocalError: local variable 'mod' referenced before assignment

======================================================================
ERROR: test_storagepath_macosx (plyer.tests.test_storagepath.TestStoragePath)
Test macOS for plyer.storagepath.
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-python3.8-plyer-2.0.0.drv-0/source/plyer/tests/test_storagepath.py", line 25, in test_storagepath_macosx
    storagepath = platform_import(
  File "/private/tmp/nix-build-python3.8-plyer-2.0.0.drv-0/source/plyer/tests/common.py", line 61, in platform_import
    return mod
UnboundLocalError: local variable 'mod' referenced before assignment

----------------------------------------------------------------------
Ran 34 tests in 0.091s

FAILED (errors=3, skipped=1)
```
I'm thinking its dependencies vary significantly by platform.
