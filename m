From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.vector: adjust inputs
Date: Sat, 21 Jan 2023 21:47:20 +0000
Message-ID: <211929.rc1083339282@nixpkgs.nixlore.dev>
In-Reply-To: <211929.patch.098cdb205648@nixpkgs.nixlore.dev>
References: <211929@nixpkgs.nixlore.dev> <211929.patch.098cdb205648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211929#discussion_r1083339282
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vector/default.nix b/pkgs/development/python-modules/vector/default.nix
> @@ -21,17 +27,31 @@ buildPythonPackage rec {
> [...]
> -  checkInputs = [ pytestCheckHook ];
> +  pythonImportsCheck = [
> +    "vector"
> +  ];
>  
> -  pythonImportsCheck = [ "vector" ];
> +  disabledTestPaths = [
> +    # jupyter_client.kernelspec.NoSuchKernel: No such kernel named python3

Sinc you add the dependency on `papermill`, might as well fix the test:
```diff
diff --git a/pkgs/development/python-modules/vector/default.nix b/pkgs/development/python-modules/vector/default.nix
index e01394a5637..1c8a7d4d86d 100644
--- a/pkgs/development/python-modules/vector/default.nix
+++ b/pkgs/development/python-modules/vector/default.nix
@@ -4,9 +4,11 @@
 , fetchPypi
 , hatch-vcs
 , hatchling
+, numba
 , numpy
 , packaging
 , papermill
+, notebook
 , pytestCheckHook
 , pythonOlder
 }:
@@ -36,6 +38,8 @@ buildPythonPackage rec {
   checkInputs = [
     awkward
     papermill
+    numba
+    notebook
     pytestCheckHook
   ];
 
@@ -43,10 +47,7 @@ buildPythonPackage rec {
     "vector"
   ];
 
-  disabledTestPaths = [
-    # jupyter_client.kernelspec.NoSuchKernel: No such kernel named python3
-    "tests/test_notebooks.py"
-  ];
+  __darwinAllowLocalNetworking = true;
 
   meta = with lib; {
     description = "Library for 2D, 3D, and Lorentz vectors, especially arrays of vectors, to solve common physics problems in a NumPy-like way";
```
