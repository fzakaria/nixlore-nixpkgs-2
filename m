From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add KLU support to sundials
Date: Sat, 08 Aug 2020 12:09:00 +0000
Message-ID: <94930.c670921615@nixpkgs.nixlore.dev>
In-Reply-To: <94930@nixpkgs.nixlore.dev>
References: <94930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94930#issuecomment-670921615
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GuillaumeDesforges you should rebase on latest master, for those that don't use `nixpkgs-review` :).

@teto with this patch:

```patch
diff --git i/pkgs/development/libraries/sundials/default.nix w/pkgs/development/libraries/sundials/default.nix
index 74907ee1cc9..d69b09ade07 100644
--- i/pkgs/development/libraries/sundials/default.nix
+++ w/pkgs/development/libraries/sundials/default.nix
@@ -15,7 +15,18 @@ stdenv.mkDerivation rec {
   pname = "sundials";
   version = "5.3.0";
 
-  buildInputs = [ python ] ++ stdenv.lib.optionals (lapackSupport) [ gfortran blas lapack ];
+  buildInputs = [
+    python
+  ]
+  ++ stdenv.lib.optionals (lapackSupport) [
+    gfortran
+    blas
+    lapack
+  ]
+  ++ stdenv.lib.optionals (kluSupport) [
+    suitesparse
+  ]
+  ;
   nativeBuildInputs = [ cmake ];
 
   src = fetchurl {
@@ -39,8 +50,8 @@ stdenv.mkDerivation rec {
     "-DLAPACK_LIBRARIES=${lapack}/lib/liblapack${stdenv.hostPlatform.extensions.sharedLibrary}"
   ] ++ stdenv.lib.optionals (kluSupport) [
     "-DKLU_ENABLE=ON"
-    "-DKLU_INCLUDE_DIR=${suitesparse.dev}/include"
-    "-DKLU_LIBRARY_DIR=${suitesparse}/lib"
+    # "-DKLU_INCLUDE_DIR=${suitesparse.dev}/include"
+    # "-DKLU_LIBRARY_DIR=${suitesparse}/lib"
   ];
 
   doCheck = true;
```

I got this cmake warnings:

```
CMake Warning at config/SundialsCMakeMacros.cmake:83 (message):
  ------------------------------------------------------------------------

  WARNING: KLU LIBRARIES NOT Found.  Please check library path



  ------------------------------------------------------------------------
Call Stack (most recent call first):
  config/SundialsKLU.cmake:72 (print_warning)
  CMakeLists.txt:1020 (include)


-- Looking for KLU libraries... FAILED
```

However, I'd still put `suitesparse` in `buildInputs`, although it's probably referenced anyway - to prevent ambiguity for cross compilations (experts might know that this is still not needed, but I'm not a NixOS' cross compiles expert :)).

----

Regarding scikit-odes' failure in tests - perhaps we should disable it for Python2 interpreters?
