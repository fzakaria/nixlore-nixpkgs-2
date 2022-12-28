From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] cura, curaengine, python3Packages.libarcus, python3Packages.libsavitar, python3Packages.uranium: 4.*.* -> 5.0.0
Date: Wed, 28 Dec 2022 16:18:44 +0000
Message-ID: <208124.patch.9d5a50051b76@nixpkgs.nixlore.dev>
In-Reply-To: <208124@nixpkgs.nixlore.dev>
References: <208124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208124/commits/9d5a50051b763e6393a58ae997ec6898d7505c9c
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `sed` expressions for the Python packages were replaced by upstream's new
ability to set the install path via a CMake `-D` variable.
---
 pkgs/applications/misc/cura/default.nix       |  8 +++----
 pkgs/applications/misc/curaengine/default.nix | 19 +++++++++++-----
 .../python-modules/libarcus/default.nix       | 20 +++++++++++------
 .../python-modules/libsavitar/default.nix     | 22 ++++++++++++-------
 .../python-modules/uranium/default.nix        | 15 ++++++++++---
 5 files changed, 57 insertions(+), 27 deletions(-)

diff --git a/pkgs/applications/misc/cura/default.nix b/pkgs/applications/misc/cura/default.nix
index 31202a4be6e3..9305f6579724 100644
--- a/pkgs/applications/misc/cura/default.nix
+++ b/pkgs/applications/misc/cura/default.nix
@@ -3,20 +3,20 @@
 
 mkDerivation rec {
   pname = "cura";
-  version = "4.13.1";
+  version = "5.2.1";
 
   src = fetchFromGitHub {
     owner = "Ultimaker";
     repo = "Cura";
     rev = version;
-    sha256 = "sha256-R88SdAxx3tkQCDInrFTKad1tPSDTSYaVAPUVmdk94Xk=";
+    sha256 = "sha256-R88SdAxx3tkQCDInrFTKad1tPSDTSYaVAPUVmdk94Xa=";
   };
 
   materials = fetchFromGitHub {
     owner = "Ultimaker";
     repo = "fdm_materials";
-    rev = "4.13.2";
-    sha256 = "sha256-7y4OcbeQHv+loJ4cMgPU0e818Zsv90EwARdztNWS8zM=";
+    rev = "5.2.0";
+    sha256 = "sha256-7y4OcbeQHv+loJ4cMgPU0e818Zsv90EwARdztNWS8za=";
   };
 
   buildInputs = [ qtbase qtquickcontrols2 qtgraphicaleffects ];
diff --git a/pkgs/applications/misc/curaengine/default.nix b/pkgs/applications/misc/curaengine/default.nix
index e92afab7c8e8..360fbc863e71 100644
--- a/pkgs/applications/misc/curaengine/default.nix
+++ b/pkgs/applications/misc/curaengine/default.nix
@@ -2,27 +2,36 @@
 , lib
 , fetchFromGitHub
 , cmake
+
+# Dependencies
+, clipper
 , libarcus
-, stb
 , protobuf
+, rapidjson
+, stb
 }:
 
 stdenv.mkDerivation rec {
   pname = "curaengine";
-  version = "4.13.1";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "Ultimaker";
     repo = "CuraEngine";
-    rev = version;
-    sha256 = "sha256-dx0Q6cuA66lG4nwR7quW5Tvs9sdxjdV4gtpxXirI4nY=";
+    # TODO: Switch back to `rev = version;` on the next release that has this fix:
+    #       https://github.com/Ultimaker/CuraEngine/commit/bb9ad578abc949c474db7a0677a355ad379ae585#diff-1e7de1ae2d059d21e1dd75d5812d5a34b0222cef273b7c3a2af62eb747f9d20aL262
+    #       for https://github.com/Ultimaker/CuraEngine/issues/1650
+    rev = "41989f284a7350b9d70b0ae2d4e53b6a16adf9c9";
+    sha256 = "10kmv388mhgy4sl0jrb4x8ypm00176mxvzbf5b6z6639xzr98jnk";
   };
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [
+    clipper
     libarcus
-    stb
     protobuf
+    rapidjson
+    stb
   ];
 
   cmakeFlags = [ "-DCURA_ENGINE_VERSION=${version}" ];
diff --git a/pkgs/development/python-modules/libarcus/default.nix b/pkgs/development/python-modules/libarcus/default.nix
index 494e786e9784..4d02f056fd49 100644
--- a/pkgs/development/python-modules/libarcus/default.nix
+++ b/pkgs/development/python-modules/libarcus/default.nix
@@ -1,17 +1,17 @@
 { lib, buildPythonPackage, python, fetchFromGitHub
 , fetchpatch
-, cmake, sip_4, protobuf, pythonOlder }:
+, cmake, sip, protobuf, pythonOlder }:
 
 buildPythonPackage rec {
   pname = "libarcus";
-  version = "4.12.0";
+  version = "5.0.0";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "Ultimaker";
     repo = "libArcus";
     rev = version;
-    sha256 = "sha256-X33ptwYj9YkVWqUDPP+Ic+hoIb+rwsLdQXvHLA9z+3w=";
+    sha256 = "0f871vx14hyjnqiqik36zmf7mi7dvzf08cqpryk8g1acj9mkh3ag";
   };
 
   patches = [
@@ -25,13 +25,19 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.4";
 
-  propagatedBuildInputs = [ sip_4 ];
+  propagatedBuildInputs = [ sip ];
   nativeBuildInputs = [ cmake ];
   buildInputs = [ protobuf ];
 
-  postPatch = ''
-    sed -i 's#''${Python3_SITEARCH}#${placeholder "out"}/${python.sitePackages}#' cmake/SIPMacros.cmake
-  '';
+  cmakeFlags = [
+    # The upstream code checks for an exact python version and errors out
+    # if we don't have that and do not pass `Python_VERSION` explicitly:
+    #     https://github.com/Ultimaker/libArcus/commit/f867664e46144fed9ae9c4f4e6a29192163fb884#diff-1e7de1ae2d059d21e1dd75d5812d5a34b0222cef273b7c3a2af62eb747f9d20aR31
+    "-DPython_VERSION=${python.pythonVersion}"
+    # Set install location to not be the global Python install dir
+    # (which is read-only in the nix store); see:
+    "-DPython_SITELIB_LOCAL=${placeholder "out"}/${python.sitePackages}"
+  ];
 
   meta = with lib; {
     description = "Communication library between internal components for Ultimaker software";
diff --git a/pkgs/development/python-modules/libsavitar/default.nix b/pkgs/development/python-modules/libsavitar/default.nix
index 588ebfcd1e95..92de254faf89 100644
--- a/pkgs/development/python-modules/libsavitar/default.nix
+++ b/pkgs/development/python-modules/libsavitar/default.nix
@@ -1,24 +1,30 @@
-{ lib, buildPythonPackage, python, pythonOlder, fetchFromGitHub, cmake, sip_4 }:
+{ lib, buildPythonPackage, python, pythonOlder, fetchFromGitHub, cmake, sip }:
 
 buildPythonPackage rec {
   pname = "libsavitar";
-  version = "4.12.0";
+  version = "5.0.0";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "Ultimaker";
     repo = "libSavitar";
     rev = version;
-    sha256 = "sha256-MAA1WtGED6lvU6N4BE6wwY1aYaFrCq/gkmQFz3VWqNA=";
+    sha256 = "05c0y2wmn094vnd3aymnwishf74l7pyal0fnwf4lhs6i2y59km38";
   };
 
-  postPatch = ''
-    sed -i 's#''${Python3_SITEARCH}#${placeholder "out"}/${python.sitePackages}#' cmake/SIPMacros.cmake
-  '';
-
   nativeBuildInputs = [ cmake ];
 
-  propagatedBuildInputs = [ sip_4 ];
+  propagatedBuildInputs = [ sip ];
+
+  cmakeFlags = [
+    # The upstream code checks for an exact python version and errors out
+    # if we don't have that and do not pass `Python_VERSION` explicitly:
+    #     https://github.com/Ultimaker/libSavitar/commit/a7ee88779574769e8c4cd82281f96d53fc4f742a#diff-1e7de1ae2d059d21e1dd75d5812d5a34b0222cef273b7c3a2af62eb747f9d20aR27
+    "-DPython_VERSION=${python.pythonVersion}"
+    # Set install location to not be the global Python install dir
+    # (which is read-only in the nix store); see:
+    "-DPython_SITELIB_LOCAL=${placeholder "out"}/${python.sitePackages}"
+  ];
 
   disabled = pythonOlder "3.4.0";
 
diff --git a/pkgs/development/python-modules/uranium/default.nix b/pkgs/development/python-modules/uranium/default.nix
index 58b96b5cd7a4..b0b6188f447b 100644
--- a/pkgs/development/python-modules/uranium/default.nix
+++ b/pkgs/development/python-modules/uranium/default.nix
@@ -2,7 +2,7 @@
 , pyqt5, numpy, scipy, shapely, libarcus, cryptography, doxygen, gettext, pythonOlder }:
 
 buildPythonPackage rec {
-  version = "4.12.0";
+  version = "5.0.0";
   pname = "uranium";
   format = "other";
 
@@ -10,7 +10,7 @@ buildPythonPackage rec {
     owner = "Ultimaker";
     repo = "Uranium";
     rev = version;
-    sha256 = "sha256-SE9xqrloPXIRTJiiqUdRKFmb4c0OjmJK5CMn6VXMFmk=";
+    sha256 = "0y98psfi5d982v941mh2jj3ln5wdsybmbz36wmh4lvgr67bdmdbf";
   };
 
   disabled = pythonOlder "3.5.0";
@@ -20,13 +20,22 @@ buildPythonPackage rec {
   nativeBuildInputs = [ cmake doxygen ];
 
   postPatch = ''
-    sed -i 's,/python''${PYTHON_VERSION_MAJOR}/dist-packages,/python''${PYTHON_VERSION_MAJOR}.''${PYTHON_VERSION_MINOR}/site-packages,g' CMakeLists.txt
     sed -i \
      -e "s,Resources.addSearchPath(os.path.join(os.path.abspath(os.path.dirname(__file__)).*,Resources.addSearchPath(\"$out/share/uranium/resources\")," \
      -e "s,self._plugin_registry.addPluginLocation(os.path.join(os.path.abspath(os.path.dirname(__file__)).*,self._plugin_registry.addPluginLocation(\"$out/lib/uranium/plugins\")," \
      UM/Application.py
   '';
 
+  cmakeFlags = [
+    # The upstream code checks for an exact python version and errors out
+    # if we don't have that and do not pass `Python_VERSION` explicitly:
+    #     https://github.com/Ultimaker/Uranium/commit/21409e7b0af35bd61b13167b655345db5f481423#diff-1e7de1ae2d059d21e1dd75d5812d5a34b0222cef273b7c3a2af62eb747f9d20aR16
+    "-DPython_VERSION=${python.pythonVersion}"
+    # Set install location to not be the global Python install dir
+    # (which is read-only in the nix store); see:
+    "-DPython_SITELIB_LOCAL=${placeholder "out"}/${python.sitePackages}"
+  ];
+
   meta = with lib; {
     description = "A Python framework for building Desktop applications";
     homepage = "https://github.com/Ultimaker/Uranium";
