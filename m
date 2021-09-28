From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: seexpr: build failure after "sip: 4.19.22 -> 4.19.24" upgrade
Date: Tue, 28 Sep 2021 16:53:31 +0000
Message-ID: <139548.c929405388@nixpkgs.nixlore.dev>
In-Reply-To: <139548@nixpkgs.nixlore.dev>
References: <139548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139548#issuecomment-929405388
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd update seexpr to 3.0.1.. but If @Hodapp87 will fail to respond, it'd be proper to remove the `seexpr` package or at least mark it as broken.

I tried to update it with this patch:
```diff
diff --git i/pkgs/development/compilers/seexpr/default.nix w/pkgs/development/compilers/seexpr/default.nix
index 5dfa08c4572..99e77263277 100644
--- i/pkgs/development/compilers/seexpr/default.nix
+++ w/pkgs/development/compilers/seexpr/default.nix
@@ -1,22 +1,78 @@
-{ lib, stdenv, fetchFromGitHub, cmake, libpng, zlib, qt4,
-bison, flex, libGLU, python2Packages
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, doxygen
+, boost
+, bison
+, flex
+, enablePython ? true
+, python3
+, doCheck ? true
+, gtest
+, enableQt ? true
+, qt5
+, enableSse4 ? true
+, enableLLVM ? true
+, llvmPackages
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "seexpr";
-  version = "2.11";
+  version = "3.0.1";
+
   src = fetchFromGitHub {
     owner  = "wdas";
     repo   = "SeExpr";
-    rev    = "v2.11";
-    sha256 = "0a44k56jf6dl36fwgg4zpc252wq5lf9cblg74mp73k82hxw439l4";
+    rev    = "v${version}";
+    sha256 = "sha256-r6mgyb/FGz4KYZOgLDgmIqjO+PSmneD3KUWjymZXtEk=";
   };
 
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ libGLU libpng zlib qt4 python2Packages.pyqt4 bison flex ];
+  nativeBuildInputs = [
+    cmake
+    doxygen
+    bison
+    flex
+  ];
+  buildInputs = [
+    boost
+  ]
+  ++ lib.optionals enablePython [
+    python3
+    python3.pkgs.sip_4
+    python3.pkgs.pyqt5
+    python3.pkgs.boost
+  ]
+  ++ lib.optionals enableQt [
+    qt5.qtbase
+    qt5.wrapQtAppsHook
+  ]
+  ++ lib.optionals enableLLVM [
+    llvmPackages.llvm
+  ]
+  ;
+  checkInputs = [
+    gtest
+  ];
+  # TODO: Remove once build is successful
+  enableParallelBuilding = false;
+  inherit doCheck;
+  cmakeFlags = [
+    "-DBOOST_DIR=${boost}"
+    "-DBOOST_LIB_DIR=${lib.getLib boost}/lib"
+    "-DENABLE_SSE4=${if enableSse4 then "ON" else "OFF"}"
+    "-DENABLE_QT5=${if enableQt then "ON" else "OFF"}"
+    "-DENABLE_LLVM_BACKEND=${if enableLLVM then "ON" else "OFF"}"
+    "-DBUILD_TESTS=${if doCheck then "ON" else "OFF"}"
+    "-DUSE_PYTHON=${if enablePython then "ON" else "OFF"}"
+  ]
+  ++ lib.optionals doCheck [
+    "-DGTEST_DIR=${gtest}"
+  ]
+  ;
   meta = with lib; {
     description = "Embeddable expression evaluation engine from Disney Animation";
-    homepage = "https://www.disneyanimation.com/technology/seexpr.html";
+    homepage = "http://wdas.github.io/SeExpr/";
     maintainers = with maintainers; [ hodapp ];
     license = licenses.asl20;
     platforms = platforms.linux;

```
But it failed with a weird error:
```
       last 10 log lines:
       > [ 66%] Building CXX object src/SeExpr2/UI/CMakeFiles/SeExpr2Editor.dir/moc_ExprDeepWater.cpp.o
       > [ 67%] Building CXX object src/SeExpr2/UI/CMakeFiles/SeExpr2Editor.dir/ExprSpecParserLex.cpp.o
       > [ 68%] Building CXX object src/SeExpr2/UI/CMakeFiles/SeExpr2Editor.dir/ExprSpecParser.cpp.o
       > [ 69%] Linking CXX shared library libSeExpr2Editor.so
       > [ 69%] Built target SeExpr2Editor
       > [ 70%] SeExpr2Editor.sip'
       > sip: Unable to find file "QtCore/QtCoremod.sip"
       > make[2]: *** [src/SeExpr2/UI/CMakeFiles/expreditor2.dir/build.make:74: src/SeExpr2/UI/sipexpred
itor2part0.cpp] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:308: src/SeExpr2/UI/CMakeFiles/expreditor2.dir/all] Error 2
       > make: *** [Makefile:146: all] Error 2
```
That's as far as I can help.
