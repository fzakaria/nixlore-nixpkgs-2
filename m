From: "barinov274" <barinov274@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python39Packages.fontmake: init at 3.3.0
Date: Thu, 28 Apr 2022 05:44:39 +0000
Message-ID: <170618.rc860505492@nixpkgs.nixlore.dev>
In-Reply-To: <170618.rc859839423@nixpkgs.nixlore.dev>
References: <170618@nixpkgs.nixlore.dev> <170618.rc859839423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170618#discussion_r860505492
X-GitHub-Login: barinov274
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fs/default.nix b/pkgs/development/python-modules/fs/default.nix
> @@ -32,7 +33,7 @@ buildPythonPackage rec {
>    # strong cycle with paramaterized
>    doCheck = false;
>    checkInputs = [ pyftpdlib mock psutil pytestCheckHook ];
> -  propagatedBuildInputs = [ six appdirs pytz ]
> +  propagatedBuildInputs = [ six appdirs pytz setuptools ]

when I remove "setuptools" then fontmake writes
```
[max@nixos:~/Documents/nixpkgs]$ fontmake
Traceback (most recent call last):
  File "/nix/store/lfw6mp25fi6yk1h473z8kj9cn42wjmfg-python3.9-fontmake-3.3.0/bin/.fontmake-wrapped", line 6, in <module>
    from fontmake.__main__ import main
  File "/nix/store/lfw6mp25fi6yk1h473z8kj9cn42wjmfg-python3.9-fontmake-3.3.0/lib/python3.9/site-packages/fontmake/__main__.py", line 21, in <module>
    from ufo2ft import CFFOptimization
  File "/nix/store/m80salh8x6jrrjxl59i5m41c8mjl8734-python3.9-ufo2ft-2.27.0/lib/python3.9/site-packages/ufo2ft/__init__.py", line 14, in <module>
    from ufo2ft.outlineCompiler import OutlineOTFCompiler, OutlineTTFCompiler
  File "/nix/store/m80salh8x6jrrjxl59i5m41c8mjl8734-python3.9-ufo2ft-2.27.0/lib/python3.9/site-packages/ufo2ft/outlineCompiler.py", line 36, in <module>
    from ufo2ft.fontInfoData import (
  File "/nix/store/m80salh8x6jrrjxl59i5m41c8mjl8734-python3.9-ufo2ft-2.27.0/lib/python3.9/site-packages/ufo2ft/fontInfoData.py", line 23, in <module>
    from fontTools import ufoLib
  File "/nix/store/fmdwl461hfhj416n905qml8zhjnk3pfi-python3.9-fonttools-4.33.3/lib/python3.9/site-packages/fontTools/ufoLib/__init__.py", line 8, in <module>
    import fs
  File "/nix/store/1q6as9qzraaazq06f8x47igmsyn9dmpl-python3.9-fs-2.4.15/lib/python3.9/site-packages/fs/__init__.py", line 4, in <module>
    __import__("pkg_resources").declare_namespace(__name__)  # type: ignore
ModuleNotFoundError: No module named 'pkg_resources'
```
