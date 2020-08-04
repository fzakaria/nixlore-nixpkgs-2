From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtg: init at 0.4.0 (Getting Things GNOME)
Date: Tue, 04 Aug 2020 22:58:36 +0000
Message-ID: <94686.rc465376074@nixpkgs.nixlore.dev>
In-Reply-To: <94686.patch.bed192427b94@nixpkgs.nixlore.dev>
References: <94686@nixpkgs.nixlore.dev> <94686.patch.bed192427b94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94686#discussion_r465376074
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/liblarch/default.nix b/pkgs/development/python-modules/liblarch/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, xvfb_run
> +, gobject-introspection
> +, gtk3
> +}:
> +
> +buildPythonPackage rec {
> +  version = "3.0.1";
> +  pname = "liblarch";

python2 fails to import the modules
```suggestion
  pname = "liblarch";
  disabled = isPy27;
```
```
ImportError: Failed to import test module: tests.test_filteredtree
Traceback (most recent call last):
  File "/nix/store/hngp562dxvyj3pfvph1nyqnr03sswxy5-python-2.7.18/lib/python2.7/unittest/loader.py", line 254, in _find_tes>
    module = self._get_module_from_name(name)
  File "/nix/store/hngp562dxvyj3pfvph1nyqnr03sswxy5-python-2.7.18/lib/python2.7/unittest/loader.py", line 232, in _get_modu>
    __import__(name)
  File "/build/source/tests/test_filteredtree.py", line 21, in <module>
    from liblarch.treenode import _Node
  File "/build/source/liblarch/__init__.py", line 21, in <module>
    from .tree import MainTree
  File "/build/source/liblarch/tree.py", line 416
    print(output, end=' ')
                     ^
SyntaxError: invalid syntax
```
