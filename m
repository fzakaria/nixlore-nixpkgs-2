From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Sun, 03 Dec 2023 10:22:23 +0000
Message-ID: <228099.rc1413042131@nixpkgs.nixlore.dev>
In-Reply-To: <228099.rc1412885479@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev> <228099.rc1412885479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1413042131
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kurbopy/default.nix b/pkgs/development/python-modules/kurbopy/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  doCheck = true;
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    unzip
> +  ];
> +  preCheck = ''
> +    unzip -o $dist/*.whl

This is a bit of a dodgy hack and I shouldn't have left it in (not without a comment).

The actual problem is the classic pytest import confusion. Because of pytest's manipulations of sys.path, the test process ends up importing `kurbopy/__init__.py` from the source directory, which does not contain the built .so, and so it fails like this:
```
/nix/store/qp5zys77biz7imbk6yy85q5pdv7qk84j-python3-3.11.6/lib/python3.11/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_basic.py:1: in <module>
    from kurbopy import Point, Vec2, TranslateScale
kurbopy/__init__.py:1: in <module>
    from .kurbopy import Point as Point
E   ModuleNotFoundError: No module named 'kurbopy.kurbopy'
```
We want it to import kurbopy from the nix store via PYTHONPATH instead.

So this hack was stealing `$dist` and using it to populate the source directory with a usable copy of the built .so, but a proper solution would be to make pytest import kurbopy from the installed directory like a proper installCheckPhase is supposed to do.

Pytest has an `--import-mode` option which should help with that kind of mess. But no matter what I do, `sys.path` always imports from `.` first. I think it's because `pytestCheckHook` does `python -m pytest`, and that's one of the side effects [noted in the docs](https://docs.pytest.org/en/7.1.x/how-to/usage.html#calling-pytest-through-python-m-pytest).

Anyway, I can just hack it to delete the module from the source directory in `preCheck`, so that it imports the installed copy from the nix store instead. With a comment explaining what's going on. :-)
