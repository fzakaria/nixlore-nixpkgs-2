From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkPythonDerivation: validate propagatedBuildInputs and buildInputs use a matching python
Date: Sat, 15 Apr 2023 23:06:40 +0000
Message-ID: <120220.rc1167647548@nixpkgs.nixlore.dev>
In-Reply-To: <120220.patch.d44390ab1862@nixpkgs.nixlore.dev>
References: <120220@nixpkgs.nixlore.dev> <120220.patch.d44390ab1862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120220#discussion_r1167647548
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -104,6 +104,61 @@ else
> [...]
> +        pos = builtins.unsafeGetAttrPos (if attrs ? "pname" then "pname" else "name") attrs;
> +      in if pos == null then "" else " at ${pos.file}:${toString pos.line}:${toString pos.column}";
> +
> +    leftPadName = name: against: let
> +        len = lib.max (lib.stringLength name) (lib.stringLength against);
> +      in lib.strings.fixedWidthString len " " name;
> +
> +    drvName = drv: drv.pname or drv.name;

Either this should just be .name or both should use lib.getName, depends on if we want versions
```

       error: Python version mismatch in 'xpybutil-0.0.6':

       The Python derivation 'xpybutil-0.0.6' depends on a Python derivation
       named 'xpybutil', but the two derivations use different versions
       of Python:

           'xpybutil-0.0.6' uses /nix/store/fdqpyj613dr0v1l1lrzqhzay7sk4xg87-python3-3.10.10
                 'xpybutil' uses /nix/store/v7h4276ij0sj48qwrf4g4cm3pfc86mmw-python3-3.9.16

       Possible solutions:

         * If 'xpybutil' is a Python library, change the reference to 'xpybutil'
           in the propagatedBuildInputs of 'xpybutil-0.0.6' to use a 'xpybutil' built from the same
           version of Python

         * If 'xpybutil' is used as a tool during the build, move the reference to
           'xpybutil' in 'xpybutil-0.0.6' from propagatedBuildInputs to nativeBuildInputs

         * If 'xpybutil' provides executables that are called at run time, pass its
           bin path to makeWrapperArgs:

               makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ xpybutil ] }" ];
```

```diff
diff --git a/pkgs/development/python-modules/xpybutil/default.nix b/pkgs/development/python-modules/xpybutil/default.nix
index cc574c58241..9236df77d84 100644
--- a/pkgs/development/python-modules/xpybutil/default.nix
+++ b/pkgs/development/python-modules/xpybutil/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchFromGitHub, xcffib, pillow }:
+{ lib, buildPythonPackage, fetchFromGitHub, xcffib, pillow, python39 }:
 
 buildPythonPackage rec {
   pname = "xpybutil";
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   };
 
   # pillow is a dependency in image.py which is not listed in setup.py
-  propagatedBuildInputs = [ pillow xcffib ];
+  propagatedBuildInputs = [ pillow xcffib python39.pkgs.xpybutil ];
 
   propagatedNativeBuildInputs = [ xcffib ];

```
