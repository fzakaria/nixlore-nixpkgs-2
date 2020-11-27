From: "fricklerhandwerk" <valentin@fricklerhandwerk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.wxPython_4_0: Fix build on darwin
Date: Fri, 27 Nov 2020 16:36:26 +0000
Message-ID: <105159.patch.de97d97627d6@nixpkgs.nixlore.dev>
In-Reply-To: <105159@nixpkgs.nixlore.dev>
References: <105159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105159/commits/de97d97627d64ef0331905bf5a2fa8c701b40f01
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wxPython/4.0.nix           | 41 ++++++++-----------
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 18 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
index 406493362c46..933b2e8aeeea 100644
--- a/pkgs/development/python-modules/wxPython/4.0.nix
+++ b/pkgs/development/python-modules/wxPython/4.0.nix
@@ -1,18 +1,6 @@
-{ lib
-, stdenv
-, buildPythonPackage
-, fetchPypi
-, pkgconfig
-, which
-, cairo
-, pango
-, python
-, doxygen
-, ncurses
-, wxGTK
-, numpy
-, pillow
-, six
+{ stdenv, buildPythonPackage, fetchPypi, pkgconfig, which, cairo, pango
+, python, doxygen, ncurses, wxGTK, wxmac, libintl, numpy, pillow, six
+, Carbon, Cocoa, WebKit
 }:
 
 buildPythonPackage rec {
@@ -26,12 +14,18 @@ buildPythonPackage rec {
 
   doCheck = false;
 
-  nativeBuildInputs = [ pkgconfig which doxygen wxGTK ];
-  buildInputs = [ ncurses wxGTK.gtk ];
+  nativeBuildInputs = [ pkgconfig which doxygen ]
+    ++ (if stdenv.isDarwin then [ wxmac ] else [ wxGTK ]);
+
+  buildInputs = [ ncurses libintl ]
+    ++ (if stdenv.isDarwin then
+      [ Carbon Cocoa WebKit ]
+    else
+      [ wxGTK.gtk ]);
 
   DOXYGEN = "${doxygen}/bin/doxygen";
 
-  preConfigure = lib.optionalString (!stdenv.isDarwin) ''
+  preConfigure = stdenv.lib.optionalString (!stdenv.isDarwin) ''
     substituteInPlace wx/lib/wxcairo/wx_pycairo.py \
       --replace 'cairoLib = None' 'cairoLib = ctypes.CDLL("${cairo}/lib/libcairo.so")'
     substituteInPlace wx/lib/wxcairo/wx_pycairo.py \
@@ -43,20 +37,19 @@ buildPythonPackage rec {
   '';
 
   buildPhase = ''
-    ${python.interpreter} build.py -v --use_syswx dox etg --nodoc sip build_py
+    ${python.interpreter} build.py -v -j$NIX_BUILD_CORES --use_syswx dox etg --nodoc sip build_py
   '';
 
   installPhase = ''
     ${python.interpreter} setup.py install --skip-build --prefix=$out
   '';
 
-  passthru = { inherit wxGTK; };
-
+  passthru = { wxWidgets = if stdenv.isDarwin then wxmac else wxGTK; };
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "Cross platform GUI toolkit for Python, Phoenix version";
     homepage = "http://wxpython.org/";
-    license = lib.licenses.wxWindows;
+    license = licenses.wxWindows;
+    maintainers = with maintainers; [ SuperSandro2000 ];
   };
-
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 447bbcbbdbec..7f10f8323761 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7865,6 +7865,7 @@ in {
   };
 
   wxPython_4_0 = callPackage ../development/python-modules/wxPython/4.0.nix {
+    inherit (pkgs.darwin.apple_sdk.frameworks) Carbon Cocoa WebKit;
     inherit (pkgs) pkgconfig;
     wxGTK = pkgs.wxGTK30.override {
       withGtk2 = false;
