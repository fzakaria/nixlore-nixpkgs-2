From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qgis: backport fix for !37042
Date: Fri, 31 Jul 2020 15:24:42 +0000
Message-ID: <94346.patch.58c2735d477f@nixpkgs.nixlore.dev>
In-Reply-To: <94346@nixpkgs.nixlore.dev>
References: <94346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94346/commits/58c2735d477fa6beb5b8ed78b5dc7a537c3f7b67
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/qgis/unwrapped.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
index e5fb05667999..07b162166d34 100644
--- a/pkgs/applications/gis/qgis/unwrapped.nix
+++ b/pkgs/applications/gis/qgis/unwrapped.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, lib, fetchFromGitHub, cmake, ninja, flex, bison, proj, geos, xlibsWrapper, sqlite, gsl
+{ mkDerivation, lib, fetchFromGitHub, fetchpatch, cmake, ninja, flex, bison, proj, geos, xlibsWrapper, sqlite, gsl
 , qwt, fcgi, python3Packages, libspatialindex, libspatialite, postgresql
 , txt2tags, openssl, libzip, hdf5, netcdf, exiv2
 , qtbase, qtwebkit, qtsensors, qca-qt5, qtkeychain, qscintilla, qtserialport, qtxmlpatterns
@@ -21,6 +21,16 @@ in mkDerivation rec {
     sha256 = "043jd81q8yps5z6sxmiizkfy0h4ni2y16lmvqnc1gb69nbnxgq71";
   };
 
+  patches = [
+    # backport fix for https://github.com/NixOS/nixpkgs/issues/37042
+    # This is in QGIS master, so will be removed as soon as it is is backported
+    # to the LTS branch.
+    (fetchpatch {
+      url = "https://github.com/qgis/QGIS/commit/3cdd03c7172476113308c3b5c89a7341b87f13c2.patch";
+      sha256 = "1bh3yihwrg8q4vbd5pn9z9am09zg4d962f5bah115h1pzp3fn7xy";
+    })
+  ];
+
   passthru = {
     inherit pythonBuildInputs;
     inherit python3Packages;
