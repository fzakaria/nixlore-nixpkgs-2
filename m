From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: python3Packages.scipy: allow overriding BLAS
Date: Wed, 10 May 2023 10:02:57 +0000
Message-ID: <230131.rc1189673806@nixpkgs.nixlore.dev>
In-Reply-To: <230131.rc1186264735@nixpkgs.nixlore.dev>
References: <230131@nixpkgs.nixlore.dev> <230131.rc1186264735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230131#discussion_r1189673806
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -19,10 +21,15 @@
>  , libxcrypt
>  }:
>  
> +assert blas.provider == numpy.blas;

> Personally, I find this rather obscure: blas is scipy's direct dependency, but we cannot just override it, we have to override numpy instead.

You are right - if a scipy dependent that also depends on `blas` will want to override `blas` it will have to:

```nix
scipy-dependent = super.scipy-dependent.override {
  scipy = super.scipy.override {
    numpy = super.numpy.override {
      blas = self.myblas;
    };
  };
};
```

And this indeed escalates. I have a different proposal that doesn't invlove asserts, with a similar thinking to what's happening in `octave`:

```patch
diff --git i/pkgs/development/python-modules/scipy/default.nix w/pkgs/development/python-modules/scipy/default.nix
index 1090e724a7f..efa80fced17 100644
--- i/pkgs/development/python-modules/scipy/default.nix
+++ w/pkgs/development/python-modules/scipy/default.nix
@@ -14,12 +14,17 @@
 , pytest
 , pytest-xdist
 , numpy
+, blas
 , pybind11
 , pooch
 , libxcrypt
 }:
 
-buildPythonPackage rec {
+let
+  numpy' = numpy.override {
+    inherit blas;
+  };
+in buildPythonPackage rec {
   pname = "scipy";
   version = "1.10.1";
   format = "pyproject";
@@ -39,14 +44,14 @@ buildPythonPackage rec {
   nativeBuildInputs = [ cython gfortran meson-python pythran pkg-config wheel ];
 
   buildInputs = [
-    numpy.blas
+    blas
     pybind11
     pooch
   ] ++ lib.optionals (pythonOlder "3.9") [
     libxcrypt
   ];
 
-  propagatedBuildInputs = [ numpy ];
+  propagatedBuildInputs = [ numpy' ];
 
   nativeCheckInputs = [ nose pytest pytest-xdist ];
 
@@ -79,7 +84,8 @@ buildPythonPackage rec {
   requiredSystemFeatures = [ "big-parallel" ]; # the tests need lots of CPU time
 
   passthru = {
-    blas = numpy.blas;
+    inherit blas;
+    numpy = numpy';
   };
 
   setupPyBuildFlags = [ "--fcompiler='gnu95'" ];
```
