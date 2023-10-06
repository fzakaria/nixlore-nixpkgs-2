From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qgis: Enable mapserver
Date: Fri, 06 Oct 2023 04:02:48 +0000
Message-ID: <259303.patch.a5e01d9cef0f@nixpkgs.nixlore.dev>
In-Reply-To: <259303@nixpkgs.nixlore.dev>
References: <259303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259303/commits/a5e01d9cef0f655937bcd1930f6ecd7610cad7ff
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here we enable QGis's internal [tileserver] implementation. I have found
this useful and the size of the binary itself is negligible (around
300kB).

[tileserver]: https://docs.qgis.org/3.28/en/docs/server_manual
---
 pkgs/applications/gis/qgis/default.nix       | 8 ++++++++
 pkgs/applications/gis/qgis/ltr.nix           | 8 ++++++++
 pkgs/applications/gis/qgis/unwrapped-ltr.nix | 1 +
 pkgs/applications/gis/qgis/unwrapped.nix     | 1 +
 4 files changed, 18 insertions(+)

diff --git a/pkgs/applications/gis/qgis/default.nix b/pkgs/applications/gis/qgis/default.nix
index 8b19c70c3b4d..787a46a5f8d4 100644
--- a/pkgs/applications/gis/qgis/default.nix
+++ b/pkgs/applications/gis/qgis/default.nix
@@ -32,6 +32,14 @@ in symlinkJoin rec {
     wrapProgram $out/bin/qgis \
       --prefix PATH : $program_PATH \
       --set PYTHONPATH $program_PYTHONPATH
+
+    wrapProgram $out/bin/qgis_mapserver \
+      --prefix PATH : $program_PATH \
+      --set PYTHONPATH $program_PYTHONPATH
+
+    wrapProgram $out/bin/qgis_mapserv.fcgi \
+      --prefix PATH : $program_PATH \
+      --set PYTHONPATH $program_PYTHONPATH
   '';
 
   passthru = {
diff --git a/pkgs/applications/gis/qgis/ltr.nix b/pkgs/applications/gis/qgis/ltr.nix
index b551fe0a1e44..fd461f3396af 100644
--- a/pkgs/applications/gis/qgis/ltr.nix
+++ b/pkgs/applications/gis/qgis/ltr.nix
@@ -32,6 +32,14 @@ in symlinkJoin rec {
     wrapProgram $out/bin/qgis \
       --prefix PATH : $program_PATH \
       --set PYTHONPATH $program_PYTHONPATH
+
+    wrapProgram $out/bin/qgis_mapserver \
+      --prefix PATH : $program_PATH \
+      --set PYTHONPATH $program_PYTHONPATH
+
+    wrapProgram $out/bin/qgis_mapserv.fcgi \
+      --prefix PATH : $program_PATH \
+      --set PYTHONPATH $program_PYTHONPATH
   '';
 
   passthru = {
diff --git a/pkgs/applications/gis/qgis/unwrapped-ltr.nix b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
index b889f32e4b2d..8f9ed370fc50 100644
--- a/pkgs/applications/gis/qgis/unwrapped-ltr.nix
+++ b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
@@ -141,6 +141,7 @@ in mkDerivation rec {
   ];
 
   cmakeFlags = [
+    (lib.cmakeBool "WITH_SERVER" true)
     (lib.cmakeBool "WITH_3D" true)
     (lib.cmakeBool "WITH_PDAL" true)
     (lib.cmakeBool "ENABLE_TESTS" false)
diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
index 033d2425f44e..c2862a208007 100644
--- a/pkgs/applications/gis/qgis/unwrapped.nix
+++ b/pkgs/applications/gis/qgis/unwrapped.nix
@@ -150,6 +150,7 @@ in mkDerivation rec {
   '';
 
   cmakeFlags = [
+    (lib.cmakeBool "WITH_SERVER" true)
     (lib.cmakeBool "WITH_3D" true)
     (lib.cmakeBool "WITH_PDAL" true)
     (lib.cmakeBool "ENABLE_TESTS" false)
