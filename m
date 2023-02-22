From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.inkex: build independently
Date: Wed, 22 Feb 2023 02:37:48 +0000
Message-ID: <217615.patch.d3dc95ac462c@nixpkgs.nixlore.dev>
In-Reply-To: <217615@nixpkgs.nixlore.dev>
References: <217615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217615/commits/d3dc95ac462c08e6b79022de75557baa76f3d85e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously it was missing the .dist-info directory.
---
 .../python-modules/inkex/default.nix          | 84 +++++++++++++------
 1 file changed, 60 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/inkex/default.nix b/pkgs/development/python-modules/inkex/default.nix
index 3f8bc99eeb6b..4cc96646bc0b 100644
--- a/pkgs/development/python-modules/inkex/default.nix
+++ b/pkgs/development/python-modules/inkex/default.nix
@@ -1,47 +1,83 @@
-{ buildPythonPackage
-, inkscape
+{ lib
+, buildPythonPackage
+, fetchFromGitLab
+, poetry-core
 , cssselect
 , lxml
 , numpy
+, packaging
+, pillow
 , pygobject3
-, python
+, pyserial
+, scour
+, gobject-introspection
+, pytestCheckHook
+, gtk3
 }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "inkex";
-  inherit (inkscape) version;
+  version = "1.2.2";
 
-  format = "other";
+  format = "pyproject";
+
+  src = fetchFromGitLab {
+    owner = "inkscape";
+    repo = "extensions";
+    rev = "EXTENSIONS_AT_INKSCAPE_${version}";
+    hash = "sha256-jw7daZQTBxLHWOpjZkMYtP1vIQvd/eLgiktWqVSjEgU=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace '"1.2.0"' '"${version}"' \
+      --replace 'scour = "^0.37"' 'scour = ">=0.37"'
+  '';
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
 
   propagatedBuildInputs = [
     cssselect
     lxml
     numpy
+    packaging
+    pillow
     pygobject3
+    pyserial
+    scour
   ];
 
-  # We just copy the files.
-  dontUnpack = true;
-  dontBuild = true;
+  pythonImportsCheck = [ "inkex" ];
 
-  # No tests installed.
-  doCheck = false;
-
-  installPhase = ''
-    runHook preInstall
+  nativeCheckInputs = [
+    gobject-introspection
+    pytestCheckHook
+  ];
 
-    mkdir -p "$out/${python.sitePackages}"
-    cp -r "${inkscape}/share/inkscape/extensions/inkex" "$out/${python.sitePackages}"
+  checkInputs = [
+    gtk3
+  ];
 
-    runHook postInstall
-  '';
+  disabledTests = [
+    "test_extract_multiple"
+    "test_lookup_and"
+  ];
 
-  meta = inkscape.meta // {
-    description = "Inkscape Extensions Library";
-    longDescription = ''
-      This module provides support for inkscape extensions, it includes support for opening svg files and processing them.
+  disabledTestPaths = [
+    # Fatal Python error: Segmentation fault
+    "tests/test_inkex_gui.py"
+    "tests/test_inkex_gui_listview.py"
+    "tests/test_inkex_gui_window.py"
+    # Failed to find pixmap 'image-missing' in /build/source/tests/data/
+    "tests/test_inkex_gui_pixmaps.py"
+  ];
 
-      Standalone, it is especially useful for running tests for Inkscape extensions.
-    '';
+  meta = {
+    description = "Library for manipulating SVG documents which is the basis for Inkscape extensions";
+    homepage = "https://gitlab.com/inkscape/extensions";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ dotlambda ];
   };
 }
