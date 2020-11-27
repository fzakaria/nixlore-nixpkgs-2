From: "Nikolay Korotkiy" <sikmir@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_qmapshack:_1.15.0_=E2=86=92_1.15.1?=
Date: Fri, 27 Nov 2020 09:41:44 +0000
Message-ID: <105127.patch.92672cfff81e@nixpkgs.nixlore.dev>
In-Reply-To: <105127@nixpkgs.nixlore.dev>
References: <105127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105127/commits/92672cfff81e2cc227b237037746ef296c551503
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/qmapshack/default.nix  | 41 +++++++++++++++++++
 pkgs/applications/misc/qmapshack/default.nix | 43 --------------------
 pkgs/top-level/all-packages.nix              |  2 +-
 3 files changed, 42 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/applications/gis/qmapshack/default.nix
 delete mode 100644 pkgs/applications/misc/qmapshack/default.nix

diff --git a/pkgs/applications/gis/qmapshack/default.nix b/pkgs/applications/gis/qmapshack/default.nix
new file mode 100644
index 000000000000..bc7d888e2c15
--- /dev/null
+++ b/pkgs/applications/gis/qmapshack/default.nix
@@ -0,0 +1,41 @@
+{ mkDerivation, lib, fetchFromGitHub, cmake
+, qtscript, qtwebengine, gdal, proj, routino, quazip }:
+
+mkDerivation rec {
+  pname = "qmapshack";
+  version = "1.15.1";
+
+  src = fetchFromGitHub {
+    owner = "Maproom";
+    repo = pname;
+    rev = "V_${version}";
+    sha256 = "1q8qczp9bgk3dzdswb1x64fcn3xg339s0yx31nablb518hcb8jkr";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ qtscript qtwebengine gdal proj routino quazip ];
+
+  cmakeFlags = [
+    "-DROUTINO_XML_PATH=${routino}/share/routino"
+    "-DQUAZIP_INCLUDE_DIR=${quazip}/include/quazip5"
+    "-DLIBQUAZIP_LIBRARY=${quazip}/lib/libquazip.so"
+  ];
+
+  patches = [
+    "${src}/FindPROJ4.patch"
+    "${src}/FindQuaZip5.patch"
+  ];
+
+  qtWrapperArgs = [
+    "--suffix PATH : ${lib.makeBinPath [ gdal routino ]}"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/Maproom/qmapshack";
+    description = "Consumer grade GIS software";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dotlambda sikmir ];
+    platforms = with platforms; linux;
+  };
+}
diff --git a/pkgs/applications/misc/qmapshack/default.nix b/pkgs/applications/misc/qmapshack/default.nix
deleted file mode 100644
index 1a8758955cef..000000000000
--- a/pkgs/applications/misc/qmapshack/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ mkDerivation, lib, fetchFromGitHub, cmake
-, qtscript, qtwebengine, gdal, proj, routino, quazip }:
-
-mkDerivation rec {
-  pname = "qmapshack";
-  version = "1.15.0";
-
-  src = fetchFromGitHub {
-    owner = "Maproom";
-    repo = pname;
-    rev = "V_${version}";
-    sha256 = "157bssrbwcc1w58b0v60jb3wrjf2ig4z6z6crjnpvflkqj5p8vwy";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [ qtscript qtwebengine gdal proj routino quazip ];
-
-  cmakeFlags = [
-    "-DROUTINO_XML_PATH=${routino}/share/routino"
-    "-DQUAZIP_INCLUDE_DIR=${quazip}/include/quazip5"
-    "-DLIBQUAZIP_LIBRARY=${quazip}/lib/libquazip.so"
-  ];
-
-  enableParallelBuilding = true;
-
-  patches = [
-    "${src}/FindPROJ4.patch"
-    "${src}/FindQuaZip5.patch"
-  ];
-
-  qtWrapperArgs = [
-    "--suffix PATH : ${lib.makeBinPath [ gdal routino ]}"
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/Maproom/qmapshack";
-    description = "Consumer grade GIS software";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ dotlambda sikmir ];
-    platforms = with platforms; linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ea78c5d1045..6aa71ede4783 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23365,7 +23365,7 @@ in
 
   garmindev = callPackage ../applications/misc/qlandkartegt/garmindev.nix {};
 
-  qmapshack = libsForQt514.callPackage ../applications/misc/qmapshack { };
+  qmapshack = libsForQt5.callPackage ../applications/gis/qmapshack { };
 
   qmediathekview = libsForQt5.callPackage ../applications/video/qmediathekview {
     boost = boost17x;
