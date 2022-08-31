From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] wip
Date: Wed, 31 Aug 2022 00:24:49 +0000
Message-ID: <189042.patch.a16843ddf16f@nixpkgs.nixlore.dev>
In-Reply-To: <189042@nixpkgs.nixlore.dev>
References: <189042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189042/commits/a16843ddf16fda3bff7d5d9c2c4a1a5e82b8669b
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cura/default.nix       |  5 ++-
 pkgs/applications/misc/curaengine/default.nix |  4 +--
 .../python-modules/libarcus/default.nix       | 36 ++++++++++---------
 .../python-modules/uranium/default.nix        |  8 +++--
 4 files changed, 32 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/misc/cura/default.nix b/pkgs/applications/misc/cura/default.nix
index c09f58b28280..13c9ea5eabd2 100644
--- a/pkgs/applications/misc/cura/default.nix
+++ b/pkgs/applications/misc/cura/default.nix
@@ -29,7 +29,7 @@ mkDerivation rec {
   cmakeFlags = [
     "-DURANIUM_DIR=${python3.pkgs.uranium.src}"
     "-DCURA_VERSION=${version}"
-    "-DPython_SITELIB_LOCAL=python/site-packages"
+    "-DPython_SITELIB_LOCAL=${python3.sitePackages}"
   ];
 
   makeWrapperArgs = [
@@ -39,6 +39,9 @@ mkDerivation rec {
 
   prePatch = ''
   substituteInPlace CMakeLists.txt --replace cura/CuraVersion.py.in CuraVersion.py.jinja
+  substituteInPlace CuraVersion.py.jinja \
+    --replace '{{ cura_debug_mode }}' False \
+    --replace '{{ cura_version }}' '${version}'
   '';
 
   postPatch = ''
diff --git a/pkgs/applications/misc/curaengine/default.nix b/pkgs/applications/misc/curaengine/default.nix
index 085fcab1475c..e0bb9883078d 100644
--- a/pkgs/applications/misc/curaengine/default.nix
+++ b/pkgs/applications/misc/curaengine/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "curaengine";
-  version = "4.13.1";
+  version = "5.1.0";
 
   src = fetchFromGitHub {
     owner = "Ultimaker";
     repo = "CuraEngine";
     rev = version;
-    sha256 = "sha256-dx0Q6cuA66lG4nwR7quW5Tvs9sdxjdV4gtpxXirI4nY=";
+    sha256 = "sha256-DCYJDcFwfMegiro/H925MZLFyWXzvXWyEQFHCQukQQI=";
   };
 
   nativeBuildInputs = [ cmake ];
diff --git a/pkgs/development/python-modules/libarcus/default.nix b/pkgs/development/python-modules/libarcus/default.nix
index 494e786e9784..dd8a93943bc7 100644
--- a/pkgs/development/python-modules/libarcus/default.nix
+++ b/pkgs/development/python-modules/libarcus/default.nix
@@ -1,36 +1,40 @@
 { lib, buildPythonPackage, python, fetchFromGitHub
 , fetchpatch
-, cmake, sip_4, protobuf, pythonOlder }:
+, cmake, sip, protobuf, pythonOlder, symlinkJoin, pkg-config, j2cli }:
 
 buildPythonPackage rec {
   pname = "libarcus";
-  version = "4.12.0";
+  version = "5.1.0";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "Ultimaker";
     repo = "libArcus";
     rev = version;
-    sha256 = "sha256-X33ptwYj9YkVWqUDPP+Ic+hoIb+rwsLdQXvHLA9z+3w=";
+    sha256 = "sha256-aGuNE7K5We/8QT8Gl/vBfFn7CXdpqbmiQZLc2JvO6pk=";
   };
 
-  patches = [
-    # Fix build against protobuf 3.18+
-    # https://github.com/Ultimaker/libArcus/issues/121
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/coryan/vcpkg/f69b85aa403b04e7d442c90db3418d484e44024f/ports/arcus/0001-fix-protobuf-deprecated.patch";
-      sha256 = "0bqj7pxzpwsamknd6gadj419x6mwx8wnlfzg4zqn6cax3cmasjb2";
-    })
-  ];
-
   disabled = pythonOlder "3.4";
 
-  propagatedBuildInputs = [ sip_4 ];
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ protobuf ];
+  propagatedBuildInputs = [ sip ];
+  nativeBuildInputs = [ cmake python pkg-config ];
+  buildInputs = [ protobuf python ];
+
+  cmakeFlags = [
+    "-DPython_SITELIB_LOCAL=${python.sitePackages}"
+  ];
 
   postPatch = ''
-    sed -i 's#''${Python3_SITEARCH}#${placeholder "out"}/${python.sitePackages}#' cmake/SIPMacros.cmake
+    sed -i '2i find_package(PkgConfig)' CMakeLists.txt
+    sed -i 's|find_package(cpython REQUIRED)|pkg_check_modules(python REQUIRED IMPORTED_TARGET python)|' CMakeLists.txt
+    sed -i 's|cpython::cpython|PkgConfig::python|g' CMakeLists.txt
+    cat CMakeLists.txt
+
+    mkdir -p build/pyArcus/
+    module_name=pyArcus sip_dir=$(pwd)/python sip_include_dirs=$(pwd)/python build_dir=$(pwd)/build/pyArcus/ \
+      ${j2cli}/bin/j2 pyproject.toml.jinja -o pyproject.toml
+    ln -s cmake/CMakeBuilder.py CMakeBuilder.py
+    ${sip}/bin/sip-build --pep484-pyi --no-protected-is-public # -y pyArcus.pyi
   '';
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/uranium/default.nix b/pkgs/development/python-modules/uranium/default.nix
index 58b96b5cd7a4..599432ea6956 100644
--- a/pkgs/development/python-modules/uranium/default.nix
+++ b/pkgs/development/python-modules/uranium/default.nix
@@ -2,7 +2,7 @@
 , pyqt5, numpy, scipy, shapely, libarcus, cryptography, doxygen, gettext, pythonOlder }:
 
 buildPythonPackage rec {
-  version = "4.12.0";
+  version = "5.1.0";
   pname = "uranium";
   format = "other";
 
@@ -10,11 +10,15 @@ buildPythonPackage rec {
     owner = "Ultimaker";
     repo = "Uranium";
     rev = version;
-    sha256 = "sha256-SE9xqrloPXIRTJiiqUdRKFmb4c0OjmJK5CMn6VXMFmk=";
+    sha256 = "sha256-3a/Ju/rU0euN3VyZacgEvgJZKsIJaEUrBdgct7YtL0c=";
   };
 
   disabled = pythonOlder "3.5.0";
 
+  cmakeFlags = [
+    "-DPython_SITELIB_LOCAL=${python.sitePackages}"
+  ];
+
   buildInputs = [ python gettext ];
   propagatedBuildInputs = [ pyqt5 numpy scipy shapely libarcus cryptography ];
   nativeBuildInputs = [ cmake doxygen ];
