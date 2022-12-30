From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: 0.2.0 -> 0.6.0
Date: Fri, 30 Dec 2022 16:54:28 +0000
Message-ID: <208157.rc1059462784@nixpkgs.nixlore.dev>
In-Reply-To: <208157.rc1059077989@nixpkgs.nixlore.dev>
References: <208157@nixpkgs.nixlore.dev> <208157.rc1059077989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208157#discussion_r1059462784
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/blueprint/default.nix b/pkgs/development/compilers/blueprint/default.nix
> @@ -29,18 +30,32 @@ stdenv.mkDerivation rec {
> [...]
>    propagatedBuildInputs = [
> -    # So that the compiler can find GIR and .ui files
>      gobject-introspection
>    ];
>  
> +  postFixup = ''
> +    makeWrapperArgs="\
> +      --prefix GI_TYPELIB_PATH : $GI_TYPELIB_PATH \

```
ModuleNotFoundError: No module named 'gi'
```

Should be sufficiently resolved by adding `pygobject3` to `PYTHON_PATH`.

----

As far as I can tell, GTK is only used for `checkPhase` so I would suggest something like

```patch
--- a/pkgs/development/compilers/blueprint/default.nix
+++ b/pkgs/development/compilers/blueprint/default.nix
@@ -30,7 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     python3
-    gtk4
   ] ++ (with python3.pkgs; [
     pygobject3
     wrapPython
@@ -40,9 +39,12 @@ stdenv.mkDerivation (finalAttrs: {
     gobject-introspection
   ];
 
+  checkInputs = [
+    gtk4
+  ];
+
   postFixup = ''
     makeWrapperArgs="\
-      --prefix GI_TYPELIB_PATH : $GI_TYPELIB_PATH \
       --prefix PYTHONPATH : \"$(toPythonPath $out):$(toPythonPath ${python3.pkgs.pygobject3})\""
     wrapPythonPrograms
   '';
```
