From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kivy: init at 2.0.0
Date: Sat, 19 Dec 2020 15:32:06 +0000
Message-ID: <104694.rc546250689@nixpkgs.nixlore.dev>
In-Reply-To: <104694.rc545926362@nixpkgs.nixlore.dev>
References: <104694@nixpkgs.nixlore.dev> <104694.rc545926362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104694#discussion_r546250689
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  /*
> +    We cannot run tests as Kivy tries to import itself before being fully
> +    installed.
> +    checkInputs = [ pytestCheckHook ];
> +    pytestFlagsArray = [ "kivy/tests" ];
> +  */
> +  doCheck = false;

The tests still fail with `ModuleNotFoundError: No module named 'kivy.graphics.instructions'`
```
ImportError while loading conftest '/build/Kivy-2.0.0/kivy/tests/conftest.py'.
tests/__init__.py:1: in <module>
    from kivy.tests.common import GraphicUnitTest, UnitTestTouch, UTMotionEvent, \
tests/common.py:24: in <module>
    from kivy.graphics.cgl import cgl_get_backend_name
graphics/__init__.py:89: in <module>
    from kivy.graphics.instructions import Callback, Canvas, CanvasBase, \
E   ModuleNotFoundError: No module named 'kivy.graphics.instructions'
```
