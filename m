From: "Thomas Watson" <twatson52@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librealsense: add pyrealsense2 Python bindings
Date: Mon, 20 Jul 2020 19:46:43 +0000
Message-ID: <93552.patch.9011730d84cc@nixpkgs.nixlore.dev>
In-Reply-To: <93552@nixpkgs.nixlore.dev>
References: <93552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93552/commits/9011730d84ccefc7eb58e622ec25782902706eaa
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/librealsense/default.nix        | 38 ++++++++++++++++++-
 .../librealsense/py_sitepackages_dir.patch    | 15 ++++++++
 pkgs/top-level/python-packages.nix            |  5 +++
 3 files changed, 56 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/libraries/librealsense/py_sitepackages_dir.patch

diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
index 263aa613a9b9..8565b019088d 100644
--- a/pkgs/development/libraries/librealsense/default.nix
+++ b/pkgs/development/libraries/librealsense/default.nix
@@ -1,4 +1,13 @@
-{ stdenv, fetchFromGitHub, cmake, libusb1, ninja, pkgconfig }:
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, libusb1
+, ninja
+, pkgconfig
+, writeTextFile
+, withPython ? false
+, pythonPackages ? null }:
 
 stdenv.mkDerivation rec {
   pname = "librealsense";
@@ -17,13 +26,38 @@ stdenv.mkDerivation rec {
     libusb1
   ];
 
+  patches = lib.optionals withPython [
+    ./py_sitepackages_dir.patch
+  ];
+
+  propagatedBuildInputs = lib.optionals withPython [
+    pythonPackages.python
+    pythonPackages.setuptools
+    pythonPackages.wheel
+  ];
+
   nativeBuildInputs = [
     cmake
     ninja
     pkgconfig
   ];
 
-  cmakeFlags = [ "-DBUILD_EXAMPLES=false" ];
+  cmakeFlags = [
+    "-DBUILD_EXAMPLES=ON"
+    "-DBUILD_GRAPHICAL_EXAMPLES=OFF"
+    "-DBUILD_GLSL_EXTENSIONS=OFF"
+  ] ++ lib.optionals withPython [
+      "-DBUILD_PYTHON_BINDINGS:bool=true"
+      "-DXXNIX_PYTHON_SITEPACKAGES=${placeholder "out"}/${pythonPackages.python.sitePackages}"
+    ];
+
+  # ensure python package contains its __init__.py. for some reason the install
+  # script does not do this, and it's questionable if intel knows it should be
+  # done
+  # ( https://github.com/IntelRealSense/meta-intel-realsense/issues/20 )
+  postInstall = if withPython then ''
+    cp ../wrappers/python/pyrealsense2/__init__.py $out/${pythonPackages.python.sitePackages}/pyrealsense2
+  '' else null;
 
   meta = with stdenv.lib; {
     description = "A cross-platform library for Intel® RealSense™ depth cameras (D400 series and the SR300)";
diff --git a/pkgs/development/libraries/librealsense/py_sitepackages_dir.patch b/pkgs/development/libraries/librealsense/py_sitepackages_dir.patch
new file mode 100644
index 000000000000..99b567a429ed
--- /dev/null
+++ b/pkgs/development/libraries/librealsense/py_sitepackages_dir.patch
@@ -0,0 +1,15 @@
+--- a/wrappers/python/CMakeLists.txt
++++ b/wrappers/python/CMakeLists.txt
+@@ -10,11 +10,11 @@
+ if (CMAKE_VERSION VERSION_LESS 3.12)
+   find_package(PythonInterp REQUIRED)
+   find_package(PythonLibs REQUIRED)
+-  set(PYTHON_INSTALL_DIR "${CMAKE_INSTALL_LIBDIR}/python${PYTHON_VERSION_MAJOR}.${PYTHON_VERSION_MINOR}/pyrealsense2" CACHE PATH "Installation directory for Python bindings")
++  set(PYTHON_INSTALL_DIR "${XXNIX_PYTHON_SITEPACKAGES}/pyrealsense2" CACHE PATH "Installation directory for Python bindings")
+   set(CMAKECONFIG_PY_INSTALL_DIR "${CMAKE_INSTALL_LIBDIR}/cmake/pyrealsense2")
+ else()
+   find_package(Python REQUIRED COMPONENTS Interpreter Development)
+-  set(PYTHON_INSTALL_DIR "${Python_SITEARCH}/pyrealsense2" CACHE PATH "Installation directory for Python bindings")
++  set(PYTHON_INSTALL_DIR "${XXNIX_PYTHON_SITEPACKAGES}/pyrealsense2" CACHE PATH "Installation directory for Python bindings")
+   set(CMAKECONFIG_PY_INSTALL_DIR "${CMAKE_INSTALL_LIBDIR}/cmake/pyrealsense2")
+ endif()
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ebf2585bfffe..e66cd463d982 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1336,6 +1336,11 @@ in {
 
   pydsdl = callPackage ../development/python-modules/pydsdl { };
 
+  pyrealsense2 = toPythonModule (pkgs.librealsense.override {
+    withPython = true;
+    pythonPackages = self;
+  });
+
   pyside = callPackage ../development/python-modules/pyside {
     inherit (pkgs) mesa;
   };
