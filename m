From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.sip: do not build tools for non-default sip module
Date: Thu, 08 Oct 2020 20:22:04 +0000
Message-ID: <100050.patch.08ca0ef4bfc2@nixpkgs.nixlore.dev>
In-Reply-To: <100050@nixpkgs.nixlore.dev>
References: <100050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100050/commits/08ca0ef4bfc2af29851f9f6f18a2f44338c87b6a
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures that the default sip and alternative sips do not have common files.
---
 pkgs/development/python-modules/pyqt/5.x.nix  |  6 ++--
 .../python-modules/sip/default.nix            | 33 ++++++++++++++-----
 2 files changed, 27 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
index 5b971c48d785..fd3c5c64f5a7 100644
--- a/pkgs/development/python-modules/pyqt/5.x.nix
+++ b/pkgs/development/python-modules/pyqt/5.x.nix
@@ -13,9 +13,9 @@
 
 let
 
-  inherit (pythonPackages) buildPythonPackage python isPy3k dbus-python enum34;
+  inherit (pythonPackages) buildPythonPackage python isPy3k dbus-python enum34 sip;
 
-  sip = (pythonPackages.sip.override { sip-module = "PyQt5.sip"; }).overridePythonAttrs(oldAttrs: {
+  pyqt5-sip = (sip.override { sipModule = "PyQt5.sip"; }).overridePythonAttrs(oldAttrs: {
     # If we install sip in another folder, then we need to create a __init__.py as well
     # if we want to be able to import it with Python 2.
     # Python 3 could rely on it being an implicit namespace package, however,
@@ -104,7 +104,7 @@ in buildPythonPackage rec {
   '';
 
   postInstall = ''
-    ln -s ${sip}/${python.sitePackages}/PyQt5/sip.* $out/${python.sitePackages}/PyQt5/
+    ln -s ${pyqt5-sip}/${python.sitePackages}/PyQt5/* $out/${python.sitePackages}/PyQt5/
     for i in $out/bin/*; do
       wrapProgram $i --prefix PYTHONPATH : "$PYTHONPATH"
     done
diff --git a/pkgs/development/python-modules/sip/default.nix b/pkgs/development/python-modules/sip/default.nix
index 0027c1c0ba5f..40eef80f6d7c 100644
--- a/pkgs/development/python-modules/sip/default.nix
+++ b/pkgs/development/python-modules/sip/default.nix
@@ -1,7 +1,11 @@
-{ lib, fetchurl, buildPythonPackage, python, isPyPy, sip-module ? "sip" }:
+{ lib, fetchurl, buildPythonPackage, python, isPyPy
+, sipModule ? "sip"
+, withModule ? true
+, withTools ? sipModule == "sip"
+}:
 
 buildPythonPackage rec {
-  pname = sip-module;
+  pname = sipModule;
   version = "4.19.24";
   format = "other";
 
@@ -12,18 +16,29 @@ buildPythonPackage rec {
     sha256 = "1ra15vb5i9gkg2vdvh16cq9x2mmzw1yi3xphxs8q34q1pf83gkgd";
   };
 
-  configurePhase = ''
-    ${python.executable} ./configure.py \
-      --sip-module ${sip-module} \
-      -d $out/${python.sitePackages} \
-      -b $out/bin -e $out/include
-  '';
+  nativeBuildInputs = [ python ];
+
+  configureScript = "${python.interpreter} configure.py";
+
+  configureFlags = (
+    if (!withModule) then [ "--no-module" ] else [
+      "--sip-module" sipModule
+      "-d" "${placeholder "out"}/${python.sitePackages}"
+    ]
+  ) ++ (
+    if (!withTools) then [ "--no-tools" ] else [
+      "-b" "${placeholder "out"}/bin"
+      "-e" "${placeholder "out"}/include"
+    ]
+  );
+
+  dontAddPrefix = true;
 
   enableParallelBuilding = true;
 
   installCheckPhase = let
     modules = [
-      sip-module
+      sipModule
       "sipconfig"
     ];
     imports = lib.concatMapStrings (module: "import ${module};") modules;
