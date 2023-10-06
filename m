From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qgis: use lib.cmakeBool
Date: Fri, 06 Oct 2023 04:02:47 +0000
Message-ID: <259303.patch.f9e1b6f21b41@nixpkgs.nixlore.dev>
In-Reply-To: <259303@nixpkgs.nixlore.dev>
References: <259303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259303/commits/f9e1b6f21b41a150b4e7ba9f0ca0c41169f33098
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/qgis/unwrapped-ltr.nix | 10 +++++-----
 pkgs/applications/gis/qgis/unwrapped.nix     | 10 +++++-----
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/gis/qgis/unwrapped-ltr.nix b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
index 6bade43a7449..b889f32e4b2d 100644
--- a/pkgs/applications/gis/qgis/unwrapped-ltr.nix
+++ b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
@@ -141,11 +141,11 @@ in mkDerivation rec {
   ];
 
   cmakeFlags = [
-    "-DWITH_3D=True"
-    "-DWITH_PDAL=TRUE"
-    "-DENABLE_TESTS=False"
-  ] ++ lib.optional (!withWebKit) "-DWITH_QTWEBKIT=OFF"
-    ++ lib.optional withGrass (let
+    (lib.cmakeBool "WITH_3D" true)
+    (lib.cmakeBool "WITH_PDAL" true)
+    (lib.cmakeBool "ENABLE_TESTS" false)
+    (lib.cmakeBool "WITH_QTWEBKIT" withWebKit)
+  ] ++ lib.optional withGrass (let
         gmajor = lib.versions.major grass.version;
         gminor = lib.versions.minor grass.version;
       in "-DGRASS_PREFIX${gmajor}=${grass}/grass${gmajor}${gminor}"
diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
index 9ddef90fa2e0..033d2425f44e 100644
--- a/pkgs/applications/gis/qgis/unwrapped.nix
+++ b/pkgs/applications/gis/qgis/unwrapped.nix
@@ -150,11 +150,11 @@ in mkDerivation rec {
   '';
 
   cmakeFlags = [
-    "-DWITH_3D=True"
-    "-DWITH_PDAL=TRUE"
-    "-DENABLE_TESTS=False"
-  ] ++ lib.optional (!withWebKit) "-DWITH_QTWEBKIT=OFF"
-    ++ lib.optional withGrass (let
+    (lib.cmakeBool "WITH_3D" true)
+    (lib.cmakeBool "WITH_PDAL" true)
+    (lib.cmakeBool "ENABLE_TESTS" false)
+    (lib.cmakeBool "WITH_QTWEBKIT" withWebKit)
+  ] ++ lib.optional withGrass (let
         gmajor = lib.versions.major grass.version;
         gminor = lib.versions.minor grass.version;
       in "-DGRASS_PREFIX${gmajor}=${grass}/grass${gmajor}${gminor}"
