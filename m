From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mat2: nautilus-plugin not working
Date: Mon, 31 Jan 2022 12:22:15 +0000
Message-ID: <157514.c1025684506@nixpkgs.nixlore.dev>
In-Reply-To: <157514@nixpkgs.nixlore.dev>
References: <157514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157514#issuecomment-1025684506
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, looks like it is there, only incomplete. For some reason `pythonPath` does not contain the contents of `propagatedBuildInputs`.

https://github.com/NixOS/nixpkgs/blob/78e2ef7e3dab7778d823977129e8f8902020ffe6/pkgs/development/python-modules/mat2/default.nix#L79

In the worse case, you can add it manually:
```diff
--- a/pkgs/development/python-modules/mat2/default.nix
+++ b/pkgs/development/python-modules/mat2/default.nix
@@ -76,7 +76,7 @@ buildPythonPackage rec {
     install -Dm 444 data/mat2.svg -t "$out/share/icons/hicolor/scalable/apps"
     install -Dm 444 doc/mat2.1 -t "$out/share/man/man1"
     install -Dm 444 nautilus/mat2.py -t "$out/share/nautilus-python/extensions"
-    buildPythonPath "$out $pythonPath"
+    buildPythonPath "$out $pythonPath $propagatedBuildInputs"
     patchPythonScript "$out/share/nautilus-python/extensions/mat2.py"
   '' + lib.optionalString dolphinIntegration ''
     install -Dm 444 dolphin/mat2.desktop -t "$out/share/kservices5/ServiceMenus"
```
but then it will fail differently:
```ShellSession
$ env "NAUTILUS_EXTENSION_DIR=$(nix-build -A gnome.nautilus-python --no-out-link)/lib/nautilus/extensions-3.0" "XDG_DATA_DIRS=$(nix-build -A mat2 --no-out-link)/share:$XDG_DATA_DIRS" nautilus
[…]
Traceback (most recent call last):
  File "/nix/store/sqd5ydp6j9pg99vqq2f3ab0ss3q4d7z0-python3.9-mat2-0.12.3/share/nautilus-python/extensions/mat2.py", line 28, in <module>
    from libmat2 import parser_factory
  File "/nix/store/sqd5ydp6j9pg99vqq2f3ab0ss3q4d7z0-python3.9-mat2-0.12.3/lib/python3.9/site-packages/libmat2/parser_factory.py", line 30, in <module>
    __load_all_parsers()
  File "/nix/store/sqd5ydp6j9pg99vqq2f3ab0ss3q4d7z0-python3.9-mat2-0.12.3/lib/python3.9/site-packages/libmat2/parser_factory.py", line 27, in __load_all_parsers
    importlib.import_module('.' + name, package='libmat2')
  File "/nix/store/gras7a25yy9f7djmzrgh1bsiiacg0s9c-python3-3.9.9/lib/python3.9/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "/nix/store/sqd5ydp6j9pg99vqq2f3ab0ss3q4d7z0-python3.9-mat2-0.12.3/lib/python3.9/site-packages/libmat2/pdf.py", line 15, in <module>
    gi.require_version('Poppler', '0.18')
  File "/nix/store/xgqn1hdpc08m0rs8pwihxwq01ba25yjc-python3.9-pygobject-3.42.0/lib/python3.9/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Poppler not available
```
so you need to fix the typelib as mentioned in the manual:

https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-unwrappable-package-gnome-shell-ext
