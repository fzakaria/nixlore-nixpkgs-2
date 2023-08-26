From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qgis-ltr: disable building tests
Date: Sat, 26 Aug 2023 17:06:51 +0000
Message-ID: <251641.patch.a791f731e345@nixpkgs.nixlore.dev>
In-Reply-To: <251641@nixpkgs.nixlore.dev>
References: <251641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251641/commits/a791f731e345efff318eb270d5cab1bb4d1273f8
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No tests are currently executed during the build process. Disable
building them to save significant amount of time and resources.
---
 pkgs/applications/gis/qgis/unwrapped-ltr.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/gis/qgis/unwrapped-ltr.nix b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
index ace9c72099302..71b0030dba785 100644
--- a/pkgs/applications/gis/qgis/unwrapped-ltr.nix
+++ b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
@@ -143,6 +143,7 @@ in mkDerivation rec {
   cmakeFlags = [
     "-DWITH_3D=True"
     "-DWITH_PDAL=TRUE"
+    "-DENABLE_TESTS=False"
   ] ++ lib.optional (!withWebKit) "-DWITH_QTWEBKIT=OFF"
     ++ lib.optional withGrass (let
         gmajor = lib.versions.major grass.version;
