From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdal: fix S57 data directory
Date: Tue, 20 Oct 2020 18:21:59 +0000
Message-ID: <101200.patch.21edc3b7e7cb@nixpkgs.nixlore.dev>
In-Reply-To: <101200@nixpkgs.nixlore.dev>
References: <101200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101200/commits/21edc3b7e7cb547516c194c9221f6bae2031863f
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GDAL's S57 driver expects [1] to be able to find various files in its data
directory. Fix this location.

[1] https://gdal.org/drivers/vector/s57.html#vector-s57
---
 pkgs/development/libraries/gdal/default.nix         | 11 +++++++++++
 .../libraries/gdal/fix-s57-directory.patch          | 13 +++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/libraries/gdal/fix-s57-directory.patch

diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
index 1295a1002328..749f22dc2ae1 100644
--- a/pkgs/development/libraries/gdal/default.nix
+++ b/pkgs/development/libraries/gdal/default.nix
@@ -66,6 +66,17 @@ stdenv.mkDerivation rec {
 
   CXXFLAGS = "-fpermissive";
 
+  # N.B. the S-57 driver needs s57objectclasses.csv and
+  # s57attributes.csv, which it would usually find via the S57_CSV environment
+  # variable. We rather apply a patch (./fix-57-directory.patch) and
+  # hard-code this directory to point into the nix store.
+  patches = [ ./fix-s57-directory.patch ];
+
+  postPatch = ''
+    substituteInPlace ogr/ogrsf_frmts/s57/s57classregistrar.cpp \
+      --replace NIX_S57_CSV \"$out/share/gdal\"
+  '';
+
   # - Unset CC and CXX as they confuse libtool.
   # - teach gdal that libdf is the legacy name for libhdf
   preConfigure = ''
diff --git a/pkgs/development/libraries/gdal/fix-s57-directory.patch b/pkgs/development/libraries/gdal/fix-s57-directory.patch
new file mode 100644
index 000000000000..0b1c51ca53e7
--- /dev/null
+++ b/pkgs/development/libraries/gdal/fix-s57-directory.patch
@@ -0,0 +1,13 @@
+diff --git a/ogr/ogrsf_frmts/s57/s57classregistrar.cpp b/ogr/ogrsf_frmts/s57/s57classregistrar.cpp
+index bfd8853246..9726c7da0b 100644
+--- a/ogr/ogrsf_frmts/s57/s57classregistrar.cpp
++++ b/ogr/ogrsf_frmts/s57/s57classregistrar.cpp
+@@ -174,6 +174,8 @@ bool S57ClassRegistrar::LoadInfo( const char * pszDirectory,
+ {
+     if( pszDirectory == nullptr )
+         pszDirectory = CPLGetConfigOption("S57_CSV",nullptr);
++    if( pszDirectory == nullptr )
++        pszDirectory = NIX_S57_CSV;
+ 
+ /* ==================================================================== */
+ /*      Read the s57objectclasses file.                                 */
