From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Improvements to qgis and grass packaging, introduce qgis-ltr derivation
Date: Fri, 17 Dec 2021 14:36:23 +0000
Message-ID: <150286.c996769779@nixpkgs.nixlore.dev>
In-Reply-To: <150286@nixpkgs.nixlore.dev>
References: <150286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150286#issuecomment-996769779
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When applied on top of the #150595 branch, the following patch successfully completes a make on darwin for `qgis`. `grass` is included but `pdal` is not.

However, it does still fail on final wrap/install, as the libraries do not link correctly and `QGIS.app` does not install.  I gave a first attempt at adjusting `postFixup` to deal with darwin rather than linux, but it's not quite right. The error that results from running the binary from the store directly is attached below. Any thoughts on how to adjust this would be welcomed!
```
$ /nix/store/y6nrf2hik7al6qcbvd4p4f5g9q9hpcnx-qgis-3.22.1/QGIS.app/Contents/MacOS/QGIS ; exit;
dyld[15182]: Library not loaded: @executable_path/lib/libqgis_app.3.22.1.dylib
  Referenced from: /nix/store/i4nldaxaqxclzx4g1qhjgzhas7nplj10-qgis-unwrapped-3.22.1/QGIS.app/Contents/MacOS/.QGIS-wrapped
  Reason: tried: '/nix/store/i4nldaxaqxclzx4g1qhjgzhas7nplj10-qgis-unwrapped-3.22.1/QGIS.app/Contents/MacOS/lib/libqgis_app.3.22.1.dylib' (not a mach-o file), '/nix/store/i4nldaxaqxclzx4g1qhjgzhas7nplj10-qgis-unwrapped-3.22.1/QGIS.app/Contents/MacOS/lib/libqgis_app.3.22.1.dylib' (not a mach-o file), '/usr/local/lib/libqgis_app.3.22.1.dylib' (no such file), '/usr/lib/libqgis_app.3.22.1.dylib' (no such file)
[1]    15182 abort      
```
The only section that can't apply cleanly to master is the `QSCI_SIP_DIR` change, since that is dependent on #150595 being merged first.
Patch is here:
```
From 429f032c2c30b3a3ca7d8f3680b307792b08539b Mon Sep 17 00:00:00 2001
From: Will Cohen <willcohen@users.noreply.github.com>
Date: Fri, 17 Dec 2021 09:31:44 -0500
Subject: [PATCH] qgis, qgis-ltr: partial fix of build on darwin

---
 pkgs/applications/gis/grass/default.nix      | 22 +++++++++++------
 pkgs/applications/gis/qgis/default.nix       |  9 +++++--
 pkgs/applications/gis/qgis/unwrapped-ltr.nix | 11 ++++++++-
 pkgs/applications/gis/qgis/unwrapped.nix     | 25 ++++++++++++++------
 pkgs/top-level/all-packages.nix              |  8 +++++--
 5 files changed, 56 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
index 7ba2dc5c8ff..a46f19b04c2 100644
--- a/pkgs/applications/gis/grass/default.nix
+++ b/pkgs/applications/gis/grass/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, flex, bison, pkg-config, zlib, libtiff, libpng, fftw
-, cairo, readline, ffmpeg, makeWrapper, wxGTK30, netcdf, blas
+, cairo, readline, ffmpeg, makeWrapper, wxGTK30, wxmac, netcdf, blas
 , proj, gdal, geos, sqlite, postgresql, libmysqlclient, python3Packages, libLAS, proj-datumgrid
 , zstd, pdal, wrapGAppsHook
 }:
@@ -16,10 +16,14 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ flex bison zlib proj gdal libtiff libpng fftw sqlite cairo
-  readline ffmpeg makeWrapper wxGTK30 netcdf geos postgresql libmysqlclient blas
-  libLAS proj-datumgrid zstd pdal wrapGAppsHook ]
-    ++ (with python3Packages; [ python python-dateutil wxPython_4_1 numpy ]);
+  buildInputs = [ flex bison zlib proj gdal libtiff libpng fftw sqlite
+  readline ffmpeg makeWrapper netcdf geos postgresql libmysqlclient blas
+  libLAS proj-datumgrid zstd wrapGAppsHook ]
+    ++ lib.optionals stdenv.isLinux [cairo pdal wxGTK30]
+    ++ lib.optional stdenv.isDarwin wxmac
+    ++ (with python3Packages; [ python python-dateutil numpy ] ++
+                              lib.optional stdenv.isDarwin wxPython_4_0 ++
+                              lib.optional stdenv.isLinux wxPython_4_1);
 
   # On Darwin the installer tries to symlink the help files into a system
   # directory
@@ -33,12 +37,11 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--with-proj-share=${proj}/share/proj"
     "--with-proj-includes=${proj.dev}/include"
-    "--with-proj-lib=${proj}/lib"
+    "--with-proj-libs=${proj}/lib"
     "--without-opengl"
     "--with-readline"
     "--with-wxwidgets"
     "--with-netcdf"
-    "--with-pdal"
     "--with-geos"
     "--with-postgres"
     "--with-postgres-libs=${postgresql.lib}/lib/"
@@ -51,6 +54,11 @@ stdenv.mkDerivation rec {
     "--with-zstd"
     "--with-fftw"
     "--with-pthread"
+  ] ++ lib.optionals stdenv.isLinux [
+    "--with-pdal"
+  ] ++ lib.optionals stdenv.isDarwin [
+    "--without-cairo" "--without-freetype"
+    "--without-x"
   ];
 
   # Otherwise a very confusing "Can't load GDAL library" error
diff --git a/pkgs/applications/gis/qgis/default.nix b/pkgs/applications/gis/qgis/default.nix
index f272fd04dd0..41f6c26c06c 100644
--- a/pkgs/applications/gis/qgis/default.nix
+++ b/pkgs/applications/gis/qgis/default.nix
@@ -1,4 +1,5 @@
-{ lib, makeWrapper, symlinkJoin
+{ lib, stdenv,
+  makeWrapper, symlinkJoin
 , qgis-unwrapped, extraPythonPackages ? (ps: [ ])
 }:
 with lib;
@@ -17,10 +18,14 @@ symlinkJoin rec {
     # unpackPhase
 
     buildPythonPath "$pythonInputs"
-
+  '' + lib.optionalString stdenv.isLinux ''
     wrapProgram $out/bin/qgis \
       --prefix PATH : $program_PATH \
       --set PYTHONPATH $program_PYTHONPATH
+  '' + lib.optionalString stdenv.isDarwin ''
+    wrapProgram $out/QGIS.app/Contents/MacOS/QGIS \
+      --prefix PATH : $program_PATH \
+      --set PYTHONPATH $program_PYTHONPATH
   '';
 
   meta = qgis-unwrapped.meta;
diff --git a/pkgs/applications/gis/qgis/unwrapped-ltr.nix b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
index 308d9f8d536..1a3b05f10d1 100644
--- a/pkgs/applications/gis/qgis/unwrapped-ltr.nix
+++ b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , mkDerivation
 , fetchFromGitHub
 , cmake
@@ -19,6 +20,7 @@
 , txt2tags
 , openssl
 , libzip
+, libtasn1
 , hdf5
 , netcdf
 , exiv2
@@ -36,6 +38,7 @@
 , withWebKit ? true
 , qtwebkit
 , makeWrapper
+, utmp
 }:
 
 let
@@ -89,6 +92,7 @@ in mkDerivation rec {
     postgresql
     txt2tags
     libzip
+    libtasn1
     hdf5
     netcdf
     qtbase
@@ -126,15 +130,20 @@ in mkDerivation rec {
     # unpackPhase
     # grass has to be availble on the command line even though we baked in
     # the path at build time using GRASS_PREFIX
+  '' + lib.optionalString stdenv.isLinux ''
     wrapProgram $out/bin/qgis \
       --prefix PATH : ${lib.makeBinPath (lib.optional withGrass grass)}
+  '' + lib.optionalString stdenv.isDarwin ''
+    wrapProgram $out/QGIS.app/Contents/MacOS/QGIS \
+      --prefix PATH : ${lib.makeBinPath (lib.optional withGrass grass)} \
+      --prefix DYLD_LIBRARY_PATH : $out/QGIS.app/Contents/MacOS/lib
   '';
 
   meta = with lib; {
     description = "A Free and Open Source Geographic Information System";
     homepage = "https://www.qgis.org";
     license = licenses.gpl2Plus;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ lsix sikmir erictapen ];
   };
 }
diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
index 141a7f2063a..8fbd834780a 100644
--- a/pkgs/applications/gis/qgis/unwrapped.nix
+++ b/pkgs/applications/gis/qgis/unwrapped.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , mkDerivation
 , fetchFromGitHub
 , cmake
@@ -19,6 +20,8 @@
 , txt2tags
 , openssl
 , libzip
+, libtasn1
+, utmp
 , hdf5
 , netcdf
 , exiv2
@@ -38,6 +41,7 @@
 , pdal
 , zstd
 , makeWrapper
+, fixDarwinDylibNames
 }:
 
 let
@@ -92,6 +96,7 @@ in mkDerivation rec {
     postgresql
     txt2tags
     libzip
+    libtasn1
     hdf5
     netcdf
     qtbase
@@ -102,10 +107,11 @@ in mkDerivation rec {
     qtserialport
     qtxmlpatterns
     qt3d
-    pdal
     zstd
-  ] ++ lib.optional withGrass grass
+  ] ++ lib.optional (!stdenv.isDarwin) pdal
+    ++ lib.optional (!stdenv.isDarwin && withGrass) grass
     ++ lib.optional withWebKit qtwebkit
+    ++ lib.optional stdenv.isDarwin utmp
     ++ pythonBuildInputs;
 
   nativeBuildInputs = [ makeWrapper cmake flex bison ninja ];
@@ -122,25 +128,30 @@ in mkDerivation rec {
   cmakeFlags = [
     "-DCMAKE_SKIP_BUILD_RPATH=OFF"
     "-DWITH_3D=True"
-    "-DWITH_PDAL=TRUE"
     "-DPYQT5_SIP_DIR=${python3Packages.pyqt5_with_qtlocation}/${python3Packages.python.sitePackages}/PyQt5/bindings"
-    "-DQSCI_SIP_DIR=${python3Packages.qscintilla-qt5}/share/sip/PyQt5"
+    "-DQSCI_SIP_DIR=${python3Packages.qscintilla-qt5}/${python3Packages.python.sitePackages}/PyQt5/bindings"
   ] ++ lib.optional (!withWebKit) "-DWITH_QTWEBKIT=OFF"
-    ++ lib.optional withGrass "-DGRASS_PREFIX7=${grass}/grass78";
+    ++ lib.optional withGrass "-DGRASS_PREFIX7=${grass}/grass78"
+    ++ lib.optional (!stdenv.isDarwin) "-DWITH_PDAL=TRUE";
 
   postFixup = ''
     # unpackPhase
     # grass has to be availble on the command line even though we baked in
-    # the path at build time using GRASS_PREFIX
+    #n the path at build time using GRASS_PREFIX
+  '' + lib.optionalString stdenv.isLinux ''
     wrapProgram $out/bin/qgis \
       --prefix PATH : ${lib.makeBinPath (lib.optional withGrass grass)}
+  '' + lib.optionalString stdenv.isDarwin ''
+    wrapProgram $out/QGIS.app/Contents/MacOS/QGIS \
+      --prefix PATH : ${lib.makeBinPath (lib.optional withGrass grass)} \
+      --prefix DYLD_LIBRARY_PATH : $out/QGIS.app/Contents/MacOS/lib
   '';
 
   meta = {
     description = "A Free and Open Source Geographic Information System";
     homepage = "https://www.qgis.org";
     license = lib.licenses.gpl2Plus;
-    platforms = with lib.platforms; linux;
+    platforms = with lib.platforms; linux ++ darwin;
     maintainers = with lib.maintainers; [ lsix sikmir erictapen ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9960ec9e948..5d4d5e2e71b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27930,11 +27930,15 @@ with pkgs;
 
   qemu-utils = callPackage ../applications/virtualization/qemu/utils.nix {};
 
-  qgis-ltr-unwrapped = libsForQt5.callPackage ../applications/gis/qgis/unwrapped-ltr.nix { };
+  qgis-ltr-unwrapped = libsForQt5.callPackage ../applications/gis/qgis/unwrapped-ltr.nix {
+    inherit (darwin.apple_sdk.libs) utmp;
+  };
 
   qgis-ltr = callPackage ../applications/gis/qgis/ltr.nix { };
 
-  qgis-unwrapped = libsForQt5.callPackage ../applications/gis/qgis/unwrapped.nix { };
+  qgis-unwrapped = libsForQt5.callPackage ../applications/gis/qgis/unwrapped.nix {
+    inherit (darwin.apple_sdk.libs) utmp;
+  };
 
   qgis = callPackage ../applications/gis/qgis { };
 
-- 
2.34.0

```
