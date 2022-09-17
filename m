From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] spatialite_tools: move to applications/gis
Date: Sat, 17 Sep 2022 20:56:25 +0000
Message-ID: <191706.patch.5fbc12bd7014@nixpkgs.nixlore.dev>
In-Reply-To: <191706@nixpkgs.nixlore.dev>
References: <191706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191706/commits/5fbc12bd70147aae7f925895a4e2beb6bae2f885
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gis/spatialite-tools/default.nix          | 59 +++++++++++++++++++
 .../libraries/spatialite-tools/default.nix    | 59 -------------------
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 61 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/applications/gis/spatialite-tools/default.nix
 delete mode 100644 pkgs/development/libraries/spatialite-tools/default.nix

diff --git a/pkgs/applications/gis/spatialite-tools/default.nix b/pkgs/applications/gis/spatialite-tools/default.nix
new file mode 100644
index 000000000000..875c33e60f3c
--- /dev/null
+++ b/pkgs/applications/gis/spatialite-tools/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, stdenv
+, fetchurl
+, pkg-config
+, freexl
+, geos
+, expat
+, librttopo
+, libspatialite
+, libxml2
+, minizip
+, proj
+, readosm
+, sqlite
+, testers
+, spatialite_tools
+}:
+
+stdenv.mkDerivation rec {
+  pname = "spatialite-tools";
+  version = "5.0.1";
+
+  src = fetchurl {
+    url = "https://www.gaia-gis.it/gaia-sins/spatialite-tools-${version}.tar.gz";
+    hash = "sha256-lgTCBeh/A3eJvFIwLGbM0TccPpjHTo7E4psHUt41Fxw=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    expat
+    freexl
+    geos
+    librttopo
+    libspatialite
+    libxml2
+    minizip
+    proj
+    readosm
+    sqlite
+  ];
+
+  enableParallelBuilding = true;
+
+  passthru.tests.version = testers.testVersion {
+    package = spatialite_tools;
+    command = "! spatialite_tool --version";
+    version = "${libspatialite.version}";
+  };
+
+  meta = with lib; {
+    description = "A complete sqlite3-compatible CLI front-end for libspatialite";
+    homepage = "https://www.gaia-gis.it/fossil/spatialite-tools";
+    license = with licenses; [ mpl11 gpl2Plus lgpl21Plus ];
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ dotlambda ];
+    mainProgram = "spatialite_tool";
+  };
+}
diff --git a/pkgs/development/libraries/spatialite-tools/default.nix b/pkgs/development/libraries/spatialite-tools/default.nix
deleted file mode 100644
index 875c33e60f3c..000000000000
--- a/pkgs/development/libraries/spatialite-tools/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, pkg-config
-, freexl
-, geos
-, expat
-, librttopo
-, libspatialite
-, libxml2
-, minizip
-, proj
-, readosm
-, sqlite
-, testers
-, spatialite_tools
-}:
-
-stdenv.mkDerivation rec {
-  pname = "spatialite-tools";
-  version = "5.0.1";
-
-  src = fetchurl {
-    url = "https://www.gaia-gis.it/gaia-sins/spatialite-tools-${version}.tar.gz";
-    hash = "sha256-lgTCBeh/A3eJvFIwLGbM0TccPpjHTo7E4psHUt41Fxw=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    expat
-    freexl
-    geos
-    librttopo
-    libspatialite
-    libxml2
-    minizip
-    proj
-    readosm
-    sqlite
-  ];
-
-  enableParallelBuilding = true;
-
-  passthru.tests.version = testers.testVersion {
-    package = spatialite_tools;
-    command = "! spatialite_tool --version";
-    version = "${libspatialite.version}";
-  };
-
-  meta = with lib; {
-    description = "A complete sqlite3-compatible CLI front-end for libspatialite";
-    homepage = "https://www.gaia-gis.it/fossil/spatialite-tools";
-    license = with licenses; [ mpl11 gpl2Plus lgpl21Plus ];
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ dotlambda ];
-    mainProgram = "spatialite_tool";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c95ee2138db..f0022fd2d668 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21815,8 +21815,6 @@ with pkgs;
 
   spaceship-prompt = callPackage ../shells/zsh/spaceship-prompt {};
 
-  spatialite_tools = callPackage ../development/libraries/spatialite-tools { };
-
   spdk = callPackage ../development/libraries/spdk { };
 
   speechd = callPackage ../development/libraries/speechd { };
@@ -26452,6 +26450,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Cocoa;
   };
 
+  spatialite_tools = callPackage ../applications/gis/spatialite-tools { };
+
   udig = callPackage ../applications/gis/udig { };
 
   whitebox-tools = callPackage ../applications/gis/whitebox-tools {
