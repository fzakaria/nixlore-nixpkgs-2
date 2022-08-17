From: "Kevin Mehall" <km@kevinmehall.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onnxruntime: init at 1.12.1 (resurrected)
Date: Wed, 17 Aug 2022 12:33:39 +0000
Message-ID: <187112.patch.25724a8c693f@nixpkgs.nixlore.dev>
In-Reply-To: <187112@nixpkgs.nixlore.dev>
References: <187112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187112/commits/25724a8c693fd7989bf60e86eb92dc00aacdeada
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/onnxruntime/default.nix           | 17 ++++++++++++++---
 pkgs/top-level/all-packages.nix                 |  4 +++-
 pkgs/top-level/python-packages.nix              |  4 ++++
 3 files changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
index e3ef22676412..7fd8cf0d3893 100644
--- a/pkgs/development/libraries/onnxruntime/default.nix
+++ b/pkgs/development/libraries/onnxruntime/default.nix
@@ -5,7 +5,7 @@
 , fetchurl
 , pkg-config
 , cmake
-, python3
+, pythonPackages
 , libpng
 , zlib
 , eigen
@@ -49,7 +49,10 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     pkg-config
-    python3
+    pythonPackages.python
+    pythonPackages.setuptools
+    pythonPackages.wheel
+    pythonPackages.pip
     gtest
   ];
 
@@ -61,10 +64,15 @@ stdenv.mkDerivation rec {
     nlohmann_json
     boost
     oneDNN
+    pythonPackages.pybind11
+  ];
+
+  propagatedBuildInputs = [
+     pythonPackages.numpy
   ];
 
   # TODO: build server, and move .so's to lib output
-  outputs = [ "out" "dev" ];
+  outputs = [ "out" "dev" "python" ];
 
   enableParallelBuilding = true;
 
@@ -79,6 +87,7 @@ stdenv.mkDerivation rec {
     "-Donnxruntime_USE_MPI=ON"
     "-Deigen_SOURCE_PATH=${eigen.src}"
     "-Donnxruntime_USE_DNNL=YES"
+    "-Donnxruntime_ENABLE_PYTHON=ON"
   ];
 
   doCheck = true;
@@ -94,6 +103,8 @@ stdenv.mkDerivation rec {
       ../include/onnxruntime/core/framework/provider_options.h \
       ../include/onnxruntime/core/providers/cpu/cpu_provider_factory.h \
       ../include/onnxruntime/core/session/onnxruntime_*.h
+    python ../setup.py bdist_wheel
+    pip install dist/*.whl --no-index --no-warn-script-location --prefix="$python" --no-cache --no-deps
   '';
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f50864cf6b41..6269a1fe23a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4382,7 +4382,9 @@ with pkgs;
 
   online-judge-tools = with python3.pkgs; toPythonApplication online-judge-tools;
 
-  onnxruntime = callPackage ../development/libraries/onnxruntime { };
+  onnxruntime = callPackage ../development/libraries/onnxruntime {
+    pythonPackages = python3Packages;
+  };
 
   xkbd = callPackage ../applications/misc/xkbd { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 37e657c5f325..6c8a0cff9c20 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6242,6 +6242,10 @@ in {
 
   onnx = callPackage ../development/python-modules/onnx { };
 
+  onnxruntime = (toPythonModule (pkgs.onnxruntime.override {
+    pythonPackages = self;
+  })).python;
+
   onvif-zeep-async = callPackage ../development/python-modules/onvif-zeep-async { };
 
   oocsi = callPackage ../development/python-modules/oocsi { };
