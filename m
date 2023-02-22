From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.radian: init at 0.6.4 and provide radianWrapper
Date: Wed, 22 Feb 2023 18:00:36 +0000
Message-ID: <217517.rc1114729747@nixpkgs.nixlore.dev>
In-Reply-To: <217517.rc1113798641@nixpkgs.nixlore.dev>
References: <217517@nixpkgs.nixlore.dev> <217517.rc1113798641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217517#discussion_r1114729747
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rchitect/default.nix b/pkgs/development/python-modules/rchitect/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    cffi
> +    six
> +  ] ++ (with rPackages; [
> +    reticulate
> +  ]);
> +
> +  nativeCheckInputs = [
> +    pytest

It's quite interesting. If you run `checkPhase` with `python3 -m pytest` it fails to import anything from `rchitect._cffi`. This is the error it generates:
```
> running install tests
> ImportError while loading conftest '/build/source/tests/conftest.py'.
> tests/conftest.py:2: in <module>
>     from rchitect import rcall
> rchitect/__init__.py:1: in <module>
>     from .setup import init, loop
> rchitect/setup.py:6: in <module>
>     from rchitect._cffi import ffi, lib
> E   ModuleNotFoundError: No module named 'rchitect._cffi'
```
If you run `pytest` directly this is not an issue. And since `pytestCheckHook` is the former, it just fails to run through the hook.
