From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] arrow-cpp: 8.0.0 -> 9.0.0
Date: Fri, 05 Aug 2022 00:48:35 +0000
Message-ID: <185124.rc938357368@nixpkgs.nixlore.dev>
In-Reply-To: <185124.rc937730360@nixpkgs.nixlore.dev>
References: <185124@nixpkgs.nixlore.dev> <185124.rc937730360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185124#discussion_r938357368
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
> @@ -83,6 +83,10 @@ buildPythonPackage rec {
>      export PYARROW_PARALLEL=$NIX_BUILD_CORES
>    '';
>  
> +  # Builds the package twice: once for build_ext and once for bdist_wheel. This
> +  # seems to be the only way to run the tests
> +  setupPyBuildFlags = [ "--inplace" ];

If I revert this, it fixes the `pythonImportsCheckPhase` on darwin, but breaks the `pytestCheckPhase`:
```
pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform darwin -- Python 3.10.5, pytest-7.1.2, pluggy-1.0.0
rootdir: /private/tmp/nix-build-python3.10-pyarrow-9.0.0.drv-1/apache-arrow-9.0.0/python, configfile: setup.cfg
plugins: hypothesis-6.50.1, lazy-fixture-0.6.3
collected 0 items / 1 error                                                    

==================================== ERRORS ====================================
________________________ ERROR collecting test session _________________________
/nix/store/rs23kn5r3qm96cq26b6bzy2w7rs5r39d-python3-3.10.5/lib/python3.10/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
<frozen importlib._bootstrap>:1050: in _gcd_import
    ???
<frozen importlib._bootstrap>:1027: in _find_and_load
    ???
<frozen importlib._bootstrap>:1006: in _find_and_load_unlocked
    ???
<frozen importlib._bootstrap>:688: in _load_unlocked
    ???
/nix/store/0fq7xcm395b20lwbrcsgnfsijfg420df-python3.10-pytest-7.1.2/lib/python3.10/site-packages/_pytest/assertion/rewrite.py:168: in exec_module
    exec(co, module.__dict__)
pyarrow/tests/conftest.py:26: in <module>
    from ..conftest import groups, defaults
E   ImportError: attempted relative import beyond top-level package
=========================== short test summary info ============================
ERROR  - ImportError: attempted relative import beyond top-level package
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.86s ===============================
```
