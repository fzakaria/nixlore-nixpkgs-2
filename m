From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gama: move to `pkgs/by-name`
Date: Tue, 10 Oct 2023 06:14:04 +0000
Message-ID: <260146.patch.5531c88d3e71@nixpkgs.nixlore.dev>
In-Reply-To: <260146@nixpkgs.nixlore.dev>
References: <260146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260146/commits/5531c88d3e715483027ebe59371eeba582d8e6df
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 .../science/geometry/gama/default.nix         | 24 -------------------
 pkgs/by-name/ga/gama/package.nix              | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 24 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/applications/science/geometry/gama/default.nix
 create mode 100644 pkgs/by-name/ga/gama/package.nix

diff --git a/pkgs/applications/science/geometry/gama/default.nix b/pkgs/applications/science/geometry/gama/default.nix
deleted file mode 100644
index 790a9b2d216e..000000000000
--- a/pkgs/applications/science/geometry/gama/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ stdenv, fetchurl, lib, expat, octave, libxml2, texinfo, zip }:
-stdenv.mkDerivation rec {
-  pname = "gama";
-  version = "2.26";
-
-  src = fetchurl {
-    url = "mirror://gnu/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-8zKPPpbp66tD2zMmcv2H5xeCSdDhUk0uYPhqwpGqx9Y=";
-  };
-
-  buildInputs = [ expat ];
-
-  nativeBuildInputs = [ texinfo zip ];
-
-  nativeCheckInputs = [ octave libxml2 ];
-  doCheck = true;
-
-  meta = with lib ; {
-    description = "Tools for adjustment of geodetic networks";
-    homepage = "https://www.gnu.org/software/gama/";
-    license = licenses.gpl3Plus;
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/by-name/ga/gama/package.nix b/pkgs/by-name/ga/gama/package.nix
new file mode 100644
index 000000000000..790a9b2d216e
--- /dev/null
+++ b/pkgs/by-name/ga/gama/package.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl, lib, expat, octave, libxml2, texinfo, zip }:
+stdenv.mkDerivation rec {
+  pname = "gama";
+  version = "2.26";
+
+  src = fetchurl {
+    url = "mirror://gnu/${pname}/${pname}-${version}.tar.gz";
+    sha256 = "sha256-8zKPPpbp66tD2zMmcv2H5xeCSdDhUk0uYPhqwpGqx9Y=";
+  };
+
+  buildInputs = [ expat ];
+
+  nativeBuildInputs = [ texinfo zip ];
+
+  nativeCheckInputs = [ octave libxml2 ];
+  doCheck = true;
+
+  meta = with lib ; {
+    description = "Tools for adjustment of geodetic networks";
+    homepage = "https://www.gnu.org/software/gama/";
+    license = licenses.gpl3Plus;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6ca8b1f03f2..60c780dcefb0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39063,8 +39063,6 @@ with pkgs;
 
   antiprism = callPackage ../applications/science/geometry/antiprism { };
 
-  gama = callPackage ../applications/science/geometry/gama { };
-
   drgeo = callPackage ../applications/science/geometry/drgeo {
     inherit (gnome2) libglade;
     guile = guile_1_8;
