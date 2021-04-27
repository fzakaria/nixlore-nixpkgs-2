From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bpython: fix build
Date: Tue, 27 Apr 2021 20:55:57 +0000
Message-ID: <120909.rc621594160@nixpkgs.nixlore.dev>
In-Reply-To: <120909.rc621504960@nixpkgs.nixlore.dev>
References: <120909@nixpkgs.nixlore.dev> <120909.rc621504960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120909#discussion_r621594160
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cwcwidth/default.nix b/pkgs/development/python-modules/cwcwidth/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1azrphpkcyggg38xvkfb9dpc4xmmm90p02kf8dkqd4d6j5w96aj8";
> +  };
> +
> +  nativeBuildInputs = [ cython ];
> +

I get:
```
============================= test session starts ==============================
platform linux -- Python 3.8.9, pytest-6.2.3, py-1.10.0, pluggy-0.13.1
rootdir: /build/cwcwidth-0.1.4
collected 0 items / 1 error                                                    

==================================== ERRORS ====================================
___________________ ERROR collecting tests/test_cwcwidth.py ____________________
ImportError while importing test module '/build/cwcwidth-0.1.4/tests/test_cwcwidth.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/lib/python3.8/importlib/__init__.py:127: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_cwcwidth.py:23: in <module>
    from cwcwidth import wcwidth, wcswidth
cwcwidth/__init__.py:32: in <module>
    from ._impl import wcwidth, wcswidth
E   ModuleNotFoundError: No module named 'cwcwidth._impl'
=========================== short test summary info ============================
ERROR tests/test_cwcwidth.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.14s ===============================
```
If I don't add the hook, tests pass:
```
----------------------------------------------------------------------
Ran 11 tests in 0.001s
```
Additionally, adding "cwcwidth._impl" to `pythonImportsCheck` works.
