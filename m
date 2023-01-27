From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-ndi: refactor to directory
Date: Fri, 27 Jan 2023 11:53:01 +0000
Message-ID: <212945.patch.e1b7c6d71ece@nixpkgs.nixlore.dev>
In-Reply-To: <212945@nixpkgs.nixlore.dev>
References: <212945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212945/commits/e1b7c6d71ece26b5911c1e21340dae58cf0848b2
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/default.nix      |  2 +-
 .../plugins/hardcode-ndi-path.patch           | 19 --------
 .../video/obs-studio/plugins/obs-ndi.nix      | 48 -------------------
 .../obs-studio/plugins/obs-ndi/default.nix    | 48 +++++++++++++++++++
 .../plugins/obs-ndi/hardcode-ndi-path.patch   | 19 ++++++++
 5 files changed, 68 insertions(+), 68 deletions(-)
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/hardcode-ndi-path.patch
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-ndi.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-ndi/default.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-ndi/hardcode-ndi-path.patch

diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
index eb57866d50cb..c796b2d84fa0 100644
--- a/pkgs/applications/video/obs-studio/plugins/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/default.nix
@@ -22,7 +22,7 @@
 
   obs-multi-rtmp = qt6Packages.callPackage ./obs-multi-rtmp { };
 
-  obs-ndi = qt6Packages.callPackage ./obs-ndi.nix { };
+  obs-ndi = qt6Packages.callPackage ./obs-ndi { };
 
   obs-nvfbc = callPackage ./obs-nvfbc.nix { };
 
diff --git a/pkgs/applications/video/obs-studio/plugins/hardcode-ndi-path.patch b/pkgs/applications/video/obs-studio/plugins/hardcode-ndi-path.patch
deleted file mode 100644
index 03b54473bb8b..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/hardcode-ndi-path.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/src/obs-ndi.cpp b/src/obs-ndi.cpp
-index 1a8aeb3..9a36ea9 100644
---- a/src/obs-ndi.cpp
-+++ b/src/obs-ndi.cpp
-@@ -132,13 +132,7 @@ const NDIlib_v5 *load_ndilib()
- 	const char *redistFolder = std::getenv(NDILIB_REDIST_FOLDER);
- 	if (redistFolder)
- 		libraryLocations.push_back(redistFolder);
--#if defined(__linux__) || defined(__APPLE__)
--	libraryLocations.push_back("/usr/lib");
--	libraryLocations.push_back("/usr/lib64");
--	libraryLocations.push_back("/usr/lib/x86_64-linux-gnu");
--	libraryLocations.push_back("/usr/local/lib");
--	libraryLocations.push_back("/usr/local/lib64");
--#endif
-+	libraryLocations.push_back("@NDI@/lib");
- 
- 	for (std::string path : libraryLocations) {
- 		blog(LOG_DEBUG, "[load_ndilib] Trying library path: '%s'", path.c_str());
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-ndi.nix b/pkgs/applications/video/obs-studio/plugins/obs-ndi.nix
deleted file mode 100644
index a16c8924adce..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-ndi.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, obs-studio, cmake, qtbase, ndi }:
-
-stdenv.mkDerivation rec {
-  pname = "obs-ndi";
-  version = "4.10.0";
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ obs-studio qtbase ndi ];
-
-  src = fetchFromGitHub {
-    owner = "Palakis";
-    repo = "obs-ndi";
-    rev = "dummy-tag-${version}";
-    sha256 = "sha256-eQ/hQ2AnwyBNOotqlUZq07m4FXoeir2f7cTVq594obc=";
-  };
-
-  patches = [
-    ./hardcode-ndi-path.patch
-  ];
-
-  postPatch = ''
-    # Add path (variable added in hardcode-ndi-path.patch)
-    sed -i -e s,@NDI@,${ndi},g src/obs-ndi.cpp
-
-    # Replace bundled NDI SDK with the upstream version
-    # (This fixes soname issues)
-    rm -rf lib/ndi
-    ln -s ${ndi}/include lib/ndi
-  '';
-
-  postInstall = ''
-    mkdir $out/lib $out/share
-    mv $out/obs-plugins/64bit $out/lib/obs-plugins
-    rm -rf $out/obs-plugins
-    mv $out/data $out/share/obs
-  '';
-
-  dontWrapQtApps = true;
-
-  meta = with lib; {
-    description = "Network A/V plugin for OBS Studio";
-    homepage = "https://github.com/Palakis/obs-ndi";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ jshcmpbll ];
-    platforms = platforms.linux;
-    hydraPlatforms = ndi.meta.hydraPlatforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-ndi/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-ndi/default.nix
new file mode 100644
index 000000000000..a16c8924adce
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-ndi/default.nix
@@ -0,0 +1,48 @@
+{ lib, stdenv, fetchFromGitHub, obs-studio, cmake, qtbase, ndi }:
+
+stdenv.mkDerivation rec {
+  pname = "obs-ndi";
+  version = "4.10.0";
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ obs-studio qtbase ndi ];
+
+  src = fetchFromGitHub {
+    owner = "Palakis";
+    repo = "obs-ndi";
+    rev = "dummy-tag-${version}";
+    sha256 = "sha256-eQ/hQ2AnwyBNOotqlUZq07m4FXoeir2f7cTVq594obc=";
+  };
+
+  patches = [
+    ./hardcode-ndi-path.patch
+  ];
+
+  postPatch = ''
+    # Add path (variable added in hardcode-ndi-path.patch)
+    sed -i -e s,@NDI@,${ndi},g src/obs-ndi.cpp
+
+    # Replace bundled NDI SDK with the upstream version
+    # (This fixes soname issues)
+    rm -rf lib/ndi
+    ln -s ${ndi}/include lib/ndi
+  '';
+
+  postInstall = ''
+    mkdir $out/lib $out/share
+    mv $out/obs-plugins/64bit $out/lib/obs-plugins
+    rm -rf $out/obs-plugins
+    mv $out/data $out/share/obs
+  '';
+
+  dontWrapQtApps = true;
+
+  meta = with lib; {
+    description = "Network A/V plugin for OBS Studio";
+    homepage = "https://github.com/Palakis/obs-ndi";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ jshcmpbll ];
+    platforms = platforms.linux;
+    hydraPlatforms = ndi.meta.hydraPlatforms;
+  };
+}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-ndi/hardcode-ndi-path.patch b/pkgs/applications/video/obs-studio/plugins/obs-ndi/hardcode-ndi-path.patch
new file mode 100644
index 000000000000..03b54473bb8b
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-ndi/hardcode-ndi-path.patch
@@ -0,0 +1,19 @@
+diff --git a/src/obs-ndi.cpp b/src/obs-ndi.cpp
+index 1a8aeb3..9a36ea9 100644
+--- a/src/obs-ndi.cpp
++++ b/src/obs-ndi.cpp
+@@ -132,13 +132,7 @@ const NDIlib_v5 *load_ndilib()
+ 	const char *redistFolder = std::getenv(NDILIB_REDIST_FOLDER);
+ 	if (redistFolder)
+ 		libraryLocations.push_back(redistFolder);
+-#if defined(__linux__) || defined(__APPLE__)
+-	libraryLocations.push_back("/usr/lib");
+-	libraryLocations.push_back("/usr/lib64");
+-	libraryLocations.push_back("/usr/lib/x86_64-linux-gnu");
+-	libraryLocations.push_back("/usr/local/lib");
+-	libraryLocations.push_back("/usr/local/lib64");
+-#endif
++	libraryLocations.push_back("@NDI@/lib");
+ 
+ 	for (std::string path : libraryLocations) {
+ 		blog(LOG_DEBUG, "[load_ndilib] Trying library path: '%s'", path.c_str());
