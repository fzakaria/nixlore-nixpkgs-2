From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.matplotlib: 3.3.4 -> 3.4.1
Date: Sat, 10 Apr 2021 10:54:07 +0000
Message-ID: <119008.c817117325@nixpkgs.nixlore.dev>
In-Reply-To: <119008@nixpkgs.nixlore.dev>
References: <119008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119008#issuecomment-817117325
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python2 tests don't work because of some pytest/pluggy incompatibility
```diff
diff --git a/pkgs/development/python-modules/matplotlib/2.nix b/pkgs/development/python-modules/matplotlib/2.nix
index e0879050704..c910a655558 100644
--- a/pkgs/development/python-modules/matplotlib/2.nix
+++ b/pkgs/development/python-modules/matplotlib/2.nix
@@ -1,4 +1,6 @@
-{ lib, stdenv, fetchPypi, writeText, python, buildPythonPackage, pycairo, backports_functools_lru_cache
+{ lib, stdenv, fetchPypi, fetchurl, writeText, python
+, buildPythonPackage, pycairo, pytestCheckHook
+, backports_functools_lru_cache
 , which, cycler, dateutil, nose, numpy, pyparsing, sphinx, tornado, kiwisolver
 , freetype, libpng, pkg-config, mock, pytz, pygobject3, gobject-introspection, functools32, subprocess32
 , fetchpatch
@@ -8,7 +10,9 @@
 , enableTk ? !stdenv.isDarwin, tcl ? null, tk ? null, tkinter ? null, libX11 ? null
 , enableQt ? false, pyqt4
 , Cocoa
+, enableTests ? false
 , pythonOlder
+, matplotlib
 }:
 
 assert enableGhostscript -> ghostscript != null;
@@ -46,8 +50,9 @@ buildPythonPackage rec {
     ++ lib.optional stdenv.isDarwin [ Cocoa ];
 
   propagatedBuildInputs =
-    [ cycler dateutil nose numpy pyparsing tornado freetype kiwisolver
-      libpng mock pytz ]
+    [ cycler dateutil nose numpy pyparsing tornado kiwisolver libpng
+      mock pytz ]
+    ++ lib.optionals (!enableTests) [ freetype ]
     ++ lib.optional (pythonOlder "3.3") backports_functools_lru_cache
     ++ lib.optionals enableGtk3 [ cairo pycairo gtk3 gobject-introspection pygobject3 ]
     ++ lib.optionals enableTk [ tcl tk tkinter libX11 ]
@@ -56,10 +61,29 @@ buildPythonPackage rec {
 
   passthru.config = {
     directories = { basedirlist = "."; };
+    test = {
+      local_freetype = enableTests;
+    };
+    packages = {
+      tests = enableTests;
+    };
   };
   setup_cfg = writeText "setup.cfg" (lib.generators.toINI {} passthru.config);
+
+  # running tests requires a specific version of freetype
+  freetype_src =
+    if enableTests then
+      fetchurl {
+        url = "mirror://sourceforge/project/freetype/freetype2/2.6.1/freetype-2.6.1.tar.gz";
+        sha256 = "053h6qn17r2rav3wisvipyxvlylqdplyhcljwbyfi8bdvbxpsg0a";
+      }
+    else null;
+
   preBuild = ''
     cp "$setup_cfg" ./setup.cfg
+  '' + lib.optionalString enableTests ''
+    mkdir build/
+    cp "$freetype_src" build/"$(stripHash "$freetype_src")"
   '';
 
   # Matplotlib tries to find Tcl/Tk by opening a Tk window and asking the
@@ -75,10 +99,14 @@ buildPythonPackage rec {
     lib.optionalString enableTk
       "sed -i '/self.tcl_tk_cache = None/s|None|${tcl_tk_cache}|' setupext.py";
 
-  # Matplotlib needs to be built against a specific version of freetype in
-  # order for all of the tests to pass.
-  doCheck = false;
+  doCheck = enableTests;
+  checkInputs = [ pytestCheckHook ];
+
+  preCheck = ''
+    cd "$out"
+  '';
 
+  passthru.tests = [ (matplotlib.override { enableTests = true; }) ];
   meta = with lib; {
     description = "Python plotting library, making publication quality plots";
     homepage    = "https://matplotlib.org/";
```
