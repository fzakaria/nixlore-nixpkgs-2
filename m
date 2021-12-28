From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kmymoney: 5.1.1 -> 5.1.2
Date: Tue, 28 Dec 2021 22:57:51 +0000
Message-ID: <152521.patch.f78a223b27dc@nixpkgs.nixlore.dev>
In-Reply-To: <152521@nixpkgs.nixlore.dev>
References: <152521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152521/commits/f78a223b27dc3c4bf287876f9f04c244f42bbddf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/kmymoney/default.nix | 49 +++++++++----------
 .../office/kmymoney/pythonpath.patch          | 13 +++++
 2 files changed, 36 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/applications/office/kmymoney/pythonpath.patch

diff --git a/pkgs/applications/office/kmymoney/default.nix b/pkgs/applications/office/kmymoney/default.nix
index 95da79cca4f2..8381d6eb38f1 100644
--- a/pkgs/applications/office/kmymoney/default.nix
+++ b/pkgs/applications/office/kmymoney/default.nix
@@ -1,4 +1,12 @@
-{ stdenv, lib, fetchurl, doxygen, extra-cmake-modules, graphviz, kdoctools
+{ lib
+, stdenv
+, mkDerivation
+, fetchurl
+, substituteAll
+, doxygen
+, extra-cmake-modules
+, graphviz
+, kdoctools
 , wrapQtAppsHook
 
 , akonadi, alkimia, aqbanking, gmp, gwenhywfar, kactivities, karchive
@@ -10,24 +18,30 @@
 # Needed for running tests:
 , qtbase, xvfb-run
 
-, python2, python3Packages
+, python3
 }:
 
-stdenv.mkDerivation rec {
+let
+  python = python3.withPackages (ps: with ps; [ weboob ]);
+in mkDerivation rec {
   pname = "kmymoney";
-  version = "5.1.1";
+  version = "5.1.2";
 
   src = fetchurl {
     url = "mirror://kde/stable/kmymoney/${version}/src/${pname}-${version}.tar.xz";
-    sha256 = "sha256-33ufeOhZb5nSgpXKc4cI8GVe4Fd4nf2SHHsbq5ZXgpg=";
+    hash = "sha256-N73E52OihJufc59z44s4nAK94cGxhE7c+n46sdW/ezs=";
   };
 
-  # Hidden dependency that wasn't included in CMakeLists.txt:
-  NIX_CFLAGS_COMPILE = "-I${kitemmodels.dev}/include/KF5";
+  patches = [
+    (substituteAll {
+      src = ./pythonpath.patch;
+      pythonpath = "${python}/${python.sitePackages}";
+    })
+  ];
 
   nativeBuildInputs = [
-    doxygen extra-cmake-modules graphviz kdoctools python2
-    python3Packages.wrapPython wrapQtAppsHook
+    doxygen extra-cmake-modules graphviz kdoctools python
+    wrapQtAppsHook
   ];
 
   buildInputs = [
@@ -35,25 +49,8 @@ stdenv.mkDerivation rec {
     kcontacts kdewebkit kdiagram kholidays kidentitymanagement kitemmodels
     libical libofx qgpgme
     sqlcipher
-
-    # Put it into buildInputs so that CMake can find it, even though we patch
-    # it into the interface later.
-    python3Packages.weboob
   ];
 
-  weboobPythonPath = [ python3Packages.weboob ];
-
-  postInstall = ''
-    buildPythonPath "$weboobPythonPath"
-    patchPythonScript "$out/share/kmymoney/weboob/kmymoneyweboob.py"
-
-    # Within the embedded Python interpreter, sys.argv is unavailable, so let's
-    # assign it to a dummy value so that the assignment of sys.argv[0] injected
-    # by patchPythonScript doesn't fail:
-    sed -i -e '1i import sys; sys.argv = [""]' \
-      "$out/share/kmymoney/weboob/kmymoneyweboob.py"
-  '';
-
   doInstallCheck = stdenv.hostPlatform == stdenv.buildPlatform;
   installCheckInputs = [ xvfb-run ];
   installCheckPhase =
diff --git a/pkgs/applications/office/kmymoney/pythonpath.patch b/pkgs/applications/office/kmymoney/pythonpath.patch
new file mode 100644
index 000000000000..504f22bdaa8b
--- /dev/null
+++ b/pkgs/applications/office/kmymoney/pythonpath.patch
@@ -0,0 +1,13 @@
+diff --git a/kmymoney/plugins/weboob/interface/weboobinterface.cpp b/kmymoney/plugins/weboob/interface/weboobinterface.cpp
+index 9d8ad440d..98de63df9 100644
+--- a/kmymoney/plugins/weboob/interface/weboobinterface.cpp
++++ b/kmymoney/plugins/weboob/interface/weboobinterface.cpp
+@@ -65,6 +65,8 @@ WeboobInterface::WeboobInterface() :
+ 
+         PyObject *sys = PyImport_ImportModule("sys");
+         PyObject *path = PyObject_GetAttrString(sys, "path");
++        PyObject *pythonpath = PyUnicode_FromString("@pythonpath@");
++        PyList_Append(path, pythonpath);
+         PyObject *pyLocation = PyUnicode_FromString(moduleLocation);
+         PyList_Append(path, pyLocation);
+ 
