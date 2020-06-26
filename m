From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cura Build Freezes on `test_sockets.py`
Date: Fri, 26 Jun 2020 06:16:46 +0000
Message-ID: <91544.c649995009@nixpkgs.nixlore.dev>
In-Reply-To: <91544@nixpkgs.nixlore.dev>
References: <91544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91544#issuecomment-649995009
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the current HEAD of master, I cannot reproduce this issue.  However, I do get a different error during the tests of `sentry-sdk-0.14.4` (which occurs far beyond the point that you experienced failures in your build.)

My error is:
```
running egg_info
writing sentry_sdk.egg-info/PKG-INFO
writing dependency_links to sentry_sdk.egg-info/dependency_links.txt
writing requirements to sentry_sdk.egg-info/requires.txt
writing top-level names to sentry_sdk.egg-info/top_level.txt
reading manifest file 'sentry_sdk.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'sentry_sdk.egg-info/SOURCES.txt'
running build_ext
trytond (unittest.loader._FailedTest) ... ERROR

======================================================================
ERROR: trytond (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: trytond
Traceback (most recent call last):
  File "/nix/store/f87w21b91cws0wbsvyfn5vnlyv491czi-python3-3.8.3/lib/python3.8/unittest/loader.py", line 154, in loadTestsFromName
    module = __import__(module_name)
  File "/build/sentry-sdk-0.14.4/sentry_sdk/integrations/trytond.py", line 7, in <module>
    from trytond.exceptions import TrytonException  # type: ignore
ModuleNotFoundError: No module named 'trytond'


----------------------------------------------------------------------
Ran 1 test in 0.001s

FAILED (errors=1)
Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
builder for '/nix/store/8lbaa3nmxp12dv1iw1wa2549zvbm7qwr-python3.8-sentry-sdk-0.14.4.drv' failed with exit code 1
cannot build derivation '/nix/store/hyxm1pgl7mpqfz82xwhawf59fnn6vjah-cura-4.6.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hyxm1pgl7mpqfz82xwhawf59fnn6vjah-cura-4.6.1.drv' failed
```
It looks like the pip package [`trytond`](https://pypi.org/project/trytond/) is not in nixpkgs, hence the failure.  Probably should skip that test, or package `trytond`.
