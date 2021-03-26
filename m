From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.envisage: 4.9.2 -> 5.0.0
Date: Fri, 26 Mar 2021 18:47:23 +0000
Message-ID: <117719.rc602519146@nixpkgs.nixlore.dev>
In-Reply-To: <117719.patch.24109ffdb637@nixpkgs.nixlore.dev>
References: <117719@nixpkgs.nixlore.dev> <117719.patch.24109ffdb637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117719#discussion_r602519146
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apptools/default.nix b/pkgs/development/python-modules/apptools/default.nix
> @@ -17,7 +17,6 @@ buildPythonPackage rec {
>      configobj
>      six
>      traitsui
> -  ] ++ lib.optionals (pythonOlder "3.9") [

Without this change I got
```
python3.9-apptools> ____ ERROR collecting apptools/preferences/tests/test_scoped_preferences.py ____
python3.9-apptools> ImportError while importing test module '/build/apptools-5.1.0/apptools/preferences/tests/test_scoped_preferences.py'.
python3.9-apptools> Hint: make sure your test modules/packages have valid Python names.
python3.9-apptools> Traceback:
python3.9-apptools> /nix/store/7hz3pcgi8pm3n6bn2fk2w32kd4nvf8g6-python3-3.9.2/lib/python3.9/importlib/__init__.py:127: in import_module
python3.9-apptools> return _bootstrap._gcd_import(name[level:], package, level)
python3.9-apptools> apptools/preferences/tests/test_scoped_preferences.py:19: in <module>
python3.9-apptools> from importlib_resources import files
python3.9-apptools> E   ModuleNotFoundError: No module named 'importlib_resources'
```
