From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] obs-studio-plugins.ndi: normalize name and folder
Date: Thu, 21 Jul 2022 23:05:22 +0000
Message-ID: <182401.patch.6553ad1fbed0@nixpkgs.nixlore.dev>
In-Reply-To: <182401@nixpkgs.nixlore.dev>
References: <182401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182401/commits/6553ad1fbed0e7c53298ade3ddeb3767096ddf7a
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/default.nix      |  4 ++-
 .../obs-studio/plugins/fix-search-path.patch  | 13 -------
 .../plugins/hardcode-ndi-path.patch           | 17 ---------
 .../video/obs-studio/plugins/ndi/default.nix  | 36 +++++++++++++++++++
 .../plugins/ndi/fix-search-path.patch         | 13 +++++++
 .../plugins/ndi/hardcode-ndi-path.patch       | 17 +++++++++
 .../video/obs-studio/plugins/obs-ndi.nix      | 36 -------------------
 7 files changed, 69 insertions(+), 67 deletions(-)
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/fix-search-path.patch
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/hardcode-ndi-path.patch
 create mode 100644 pkgs/applications/video/obs-studio/plugins/ndi/default.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/ndi/fix-search-path.patch
 create mode 100644 pkgs/applications/video/obs-studio/plugins/ndi/hardcode-ndi-path.patch
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-ndi.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
index ea3c509b912a..c231037277dc 100644
--- a/pkgs/applications/video/obs-studio/plugins/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/default.nix
@@ -15,7 +15,9 @@ rec {
   multi-rtmp = libsForQt5.callPackage ./multi-rtmp {};
     obs-multi-rtmp = multi-rtmp; # Alias added 2022-07-21
 
-  obs-ndi = libsForQt5.callPackage ./obs-ndi.nix {};
+  ndi = libsForQt5.callPackage ./ndi {};
+    obs-ndi = ndi; # Alias added 2022-07-21
+
   obs-websocket = libsForQt5.callPackage ./obs-websocket.nix {};
   wlrobs = callPackage ./wlrobs.nix {};
   obs-nvfbc = callPackage ./obs-nvfbc.nix {};
diff --git a/pkgs/applications/video/obs-studio/plugins/fix-search-path.patch b/pkgs/applications/video/obs-studio/plugins/fix-search-path.patch
deleted file mode 100644
index 4503447ff5dc..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/fix-search-path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/external/FindLibObs.cmake b/external/FindLibObs.cmake
-index ab0a3de..19c63ee 100644
---- a/external/FindLibObs.cmake
-+++ b/external/FindLibObs.cmake
-@@ -95,7 +95,7 @@ if(LIBOBS_FOUND)
- 
- 	set(LIBOBS_INCLUDE_DIRS ${LIBOBS_INCLUDE_DIR} ${W32_PTHREADS_INCLUDE_DIR})
- 	set(LIBOBS_LIBRARIES ${LIBOBS_LIB} ${W32_PTHREADS_LIB})
--	include(${LIBOBS_INCLUDE_DIR}/../cmake/external/ObsPluginHelpers.cmake)
-+	include(external/ObsPluginHelpers.cmake)
- 
- 	# allows external plugins to easily use/share common dependencies that are often included with libobs (such as FFmpeg)
- 	if(NOT DEFINED INCLUDED_LIBOBS_CMAKE_MODULES)
diff --git a/pkgs/applications/video/obs-studio/plugins/hardcode-ndi-path.patch b/pkgs/applications/video/obs-studio/plugins/hardcode-ndi-path.patch
deleted file mode 100644
index caef96c381f2..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/hardcode-ndi-path.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/src/obs-ndi.cpp b/src/obs-ndi.cpp
-index 493831c..7b0f8db 100644
---- a/src/obs-ndi.cpp
-+++ b/src/obs-ndi.cpp
-@@ -197,11 +197,7 @@ const char* obs_module_description()
- const NDIlib_v4* load_ndilib()
- {
- 	QStringList locations;
--	locations << QString(qgetenv(NDILIB_REDIST_FOLDER));
--#if defined(__linux__) || defined(__APPLE__)
--	locations << "/usr/lib";
--	locations << "/usr/local/lib";
--#endif
-+	locations << "@NDI@/lib";
- 
- 	for (QString path : locations) {
- 		blog(LOG_INFO, "Trying '%s'", path.toUtf8().constData());
diff --git a/pkgs/applications/video/obs-studio/plugins/ndi/default.nix b/pkgs/applications/video/obs-studio/plugins/ndi/default.nix
new file mode 100644
index 000000000000..76d4ec85a014
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/ndi/default.nix
@@ -0,0 +1,36 @@
+{ lib, stdenv, fetchFromGitHub, obs-studio, cmake, qtbase, ndi }:
+
+stdenv.mkDerivation rec {
+  pname = "obs-ndi";
+  version = "4.9.1";
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ obs-studio qtbase ndi ];
+
+  src = fetchFromGitHub {
+    owner = "Palakis";
+    repo = "obs-ndi";
+    rev = version;
+    sha256 = "1y3xdqp55jayhg4sinwiwpk194zc4f4jf0abz647x2fprsk9jz7s";
+  };
+
+  patches = [ ./fix-search-path.patch ./hardcode-ndi-path.patch ];
+
+  postPatch = "sed -i -e s,@NDI@,${ndi},g src/obs-ndi.cpp";
+
+  cmakeFlags = [
+    "-DLIBOBS_INCLUDE_DIR=${obs-studio}/include/obs"
+    "-DLIBOBS_LIB=${obs-studio}/lib"
+    "-DCMAKE_CXX_FLAGS=-I${obs-studio.src}/UI/obs-frontend-api"
+  ];
+
+  dontWrapQtApps = true;
+
+  meta = with lib; {
+    description = "Network A/V plugin for OBS Studio";
+    homepage = "https://github.com/Palakis/obs-ndi";
+    maintainers = with maintainers; [ jshcmpbll ];
+    license = licenses.gpl2;
+    platforms = with platforms; linux;
+  };
+}
diff --git a/pkgs/applications/video/obs-studio/plugins/ndi/fix-search-path.patch b/pkgs/applications/video/obs-studio/plugins/ndi/fix-search-path.patch
new file mode 100644
index 000000000000..4503447ff5dc
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/ndi/fix-search-path.patch
@@ -0,0 +1,13 @@
+diff --git a/external/FindLibObs.cmake b/external/FindLibObs.cmake
+index ab0a3de..19c63ee 100644
+--- a/external/FindLibObs.cmake
++++ b/external/FindLibObs.cmake
+@@ -95,7 +95,7 @@ if(LIBOBS_FOUND)
+ 
+ 	set(LIBOBS_INCLUDE_DIRS ${LIBOBS_INCLUDE_DIR} ${W32_PTHREADS_INCLUDE_DIR})
+ 	set(LIBOBS_LIBRARIES ${LIBOBS_LIB} ${W32_PTHREADS_LIB})
+-	include(${LIBOBS_INCLUDE_DIR}/../cmake/external/ObsPluginHelpers.cmake)
++	include(external/ObsPluginHelpers.cmake)
+ 
+ 	# allows external plugins to easily use/share common dependencies that are often included with libobs (such as FFmpeg)
+ 	if(NOT DEFINED INCLUDED_LIBOBS_CMAKE_MODULES)
diff --git a/pkgs/applications/video/obs-studio/plugins/ndi/hardcode-ndi-path.patch b/pkgs/applications/video/obs-studio/plugins/ndi/hardcode-ndi-path.patch
new file mode 100644
index 000000000000..caef96c381f2
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/ndi/hardcode-ndi-path.patch
@@ -0,0 +1,17 @@
+diff --git a/src/obs-ndi.cpp b/src/obs-ndi.cpp
+index 493831c..7b0f8db 100644
+--- a/src/obs-ndi.cpp
++++ b/src/obs-ndi.cpp
+@@ -197,11 +197,7 @@ const char* obs_module_description()
+ const NDIlib_v4* load_ndilib()
+ {
+ 	QStringList locations;
+-	locations << QString(qgetenv(NDILIB_REDIST_FOLDER));
+-#if defined(__linux__) || defined(__APPLE__)
+-	locations << "/usr/lib";
+-	locations << "/usr/local/lib";
+-#endif
++	locations << "@NDI@/lib";
+ 
+ 	for (QString path : locations) {
+ 		blog(LOG_INFO, "Trying '%s'", path.toUtf8().constData());
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-ndi.nix b/pkgs/applications/video/obs-studio/plugins/obs-ndi.nix
deleted file mode 100644
index 76d4ec85a014..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-ndi.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, obs-studio, cmake, qtbase, ndi }:
-
-stdenv.mkDerivation rec {
-  pname = "obs-ndi";
-  version = "4.9.1";
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ obs-studio qtbase ndi ];
-
-  src = fetchFromGitHub {
-    owner = "Palakis";
-    repo = "obs-ndi";
-    rev = version;
-    sha256 = "1y3xdqp55jayhg4sinwiwpk194zc4f4jf0abz647x2fprsk9jz7s";
-  };
-
-  patches = [ ./fix-search-path.patch ./hardcode-ndi-path.patch ];
-
-  postPatch = "sed -i -e s,@NDI@,${ndi},g src/obs-ndi.cpp";
-
-  cmakeFlags = [
-    "-DLIBOBS_INCLUDE_DIR=${obs-studio}/include/obs"
-    "-DLIBOBS_LIB=${obs-studio}/lib"
-    "-DCMAKE_CXX_FLAGS=-I${obs-studio.src}/UI/obs-frontend-api"
-  ];
-
-  dontWrapQtApps = true;
-
-  meta = with lib; {
-    description = "Network A/V plugin for OBS Studio";
-    homepage = "https://github.com/Palakis/obs-ndi";
-    maintainers = with maintainers; [ jshcmpbll ];
-    license = licenses.gpl2;
-    platforms = with platforms; linux;
-  };
-}
