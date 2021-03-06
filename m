From: "koslambrou" <koslambrou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eddy: init at 1.2.1
Date: Sat, 06 Mar 2021 18:16:24 +0000
Message-ID: <115261.rc588912995@nixpkgs.nixlore.dev>
In-Reply-To: <115261.rc588910560@nixpkgs.nixlore.dev>
References: <115261@nixpkgs.nixlore.dev> <115261.rc588910560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115261#discussion_r588912995
X-GitHub-Login: koslambrou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/eddy/default.nix b/pkgs/applications/graphics/eddy/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    qt5.full
> +    python37Packages.setuptools
> +    python37Packages.rfc3987
> +    python37Packages.JPype1
> +    python37Packages.pyqt5
> +  ];
> +
> +  doCheck = false;

Because they don't compile. I'm getting the following error:
```
owl (unittest.loader._FailedTest) ... ERROR

======================================================================
ERROR: owl (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: owl
Traceback (most recent call last):
  File "/nix/store/l7blkply3aw5cs825jzgv1pg3z8fhrzd-python3-3.7.10/lib/python3.7/unittest/loader.py", line 154, in loadTestsFromName
    module = __import__(module_name)
  File "/build/source/eddy/core/owl.py", line 36, in <module>
    from PyQt5 import QtXmlPatterns
ImportError: cannot import name 'QtXmlPatterns' from 'PyQt5' (/nix/store/sxwhf70k8p1sjk3b03vbw2fms7hsppis-python3.7-PyQt5-5.15.2/lib/python3.7/site-packages/PyQt5/__init__.py)


----------------------------------------------------------------------
Ran 1 test in 0.001s

FAILED (errors=1)
Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
builder for '/nix/store/ap9pgiyslm0dibija2r81rfdiq1yakc9-eddy-1.2.1.drv' failed with exit code 1
error: build of '/nix/store/ap9pgiyslm0dibija2r81rfdiq1yakc9-eddy-1.2.1.drv' failed
```
