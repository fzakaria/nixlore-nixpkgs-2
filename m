From: "James Brock" <jamesbrock@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Thu, 29 Sep 2022 03:11:45 +0000
Message-ID: <193452.patch.fa9b6a0a9f3a@nixpkgs.nixlore.dev>
In-Reply-To: <193452@nixpkgs.nixlore.dev>
References: <193452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193452/commits/fa9b6a0a9f3a5764d90db84bd07f2d3c034db5e2
X-GitHub-Login: jamesdbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggestions from @SuperSandro2000

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../python-modules/wxPython/4.2.nix           | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/wxPython/4.2.nix b/pkgs/development/python-modules/wxPython/4.2.nix
index 22e0607a9b01..44afe551fed2 100644
--- a/pkgs/development/python-modules/wxPython/4.2.nix
+++ b/pkgs/development/python-modules/wxPython/4.2.nix
@@ -28,9 +28,6 @@
 , webkitgtk
 , autoPatchelfHook
 }:
-let
-  dynamic-linker = stdenv.cc.bintools.dynamicLinker;
-in
 buildPythonPackage rec {
   pname = "wxPython";
   version = "4.2.0";
@@ -41,10 +38,6 @@ buildPythonPackage rec {
     sha256 = "663cebc4509d7e5d113518865fe274f77f95434c5d57bc386ed58d65ceed86c7";
   };
 
-  # https://github.com/NixOS/nixpkgs/issues/75759
-  # https://github.com/wxWidgets/Phoenix/issues/1316
-  doCheck = false;
-
   nativeBuildInputs = [
     which
     doxygen
@@ -80,9 +73,9 @@ buildPythonPackage rec {
   preConfigure = lib.optionalString (!stdenv.isDarwin) ''
     substituteInPlace wx/lib/wxcairo/wx_pycairo.py \
       --replace '_dlls = dict()' '_dlls = {k: ctypes.CDLL(v) for k, v in [
-        ("gdk",        "${wxGTK.gtk}/lib/libgtk-x11-3.0.so"),
-        ("pangocairo", "${pango.out}/lib/libpangocairo-1.0.so"),
-        ("cairoLib = None", "cairoLib = ctypes.CDLL('${cairo}/lib/libcairo.so')"),
+        ("gdk",        "${lib.getLib wxGTK.gtk}/lib/libgtk-x11-3.0.so"),
+        ("pangocairo", "${lib.getLib pango}/lib/libpangocairo-1.0.so"),
+        ("cairoLib = None", "cairoLib = ctypes.CDLL('${lib.getLib cairo}/lib/libcairo.so')"),
         ("appsvc",     None)
       ]}'
   '';
@@ -96,10 +89,14 @@ buildPythonPackage rec {
     wrapPythonPrograms
   '';
 
+  # https://github.com/NixOS/nixpkgs/issues/75759
+  # https://github.com/wxWidgets/Phoenix/issues/1316
+  doCheck = false;
+
   meta = with lib; {
     broken = stdenv.isDarwin;
     description = "Cross platform GUI toolkit for Python, Phoenix version";
-    homepage = "http://wxpython.org/";
+    homepage = "https://wxpython.org/";
     license = licenses.wxWindows;
     maintainers = with maintainers; [ tfmoraes ];
   };
