From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qgis: merge qgis and qgis-ltr definitions in to one
Date: Fri, 06 Oct 2023 20:06:32 +0000
Message-ID: <259445.patch.1571fb75203e@nixpkgs.nixlore.dev>
In-Reply-To: <259445@nixpkgs.nixlore.dev>
References: <259445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259445/commits/1571fb75203e9d58c827b1f732d254e0750195de
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/qgis/default.nix       |   7 +-
 pkgs/applications/gis/qgis/ltr.nix           |  43 -----
 pkgs/applications/gis/qgis/unwrapped-ltr.nix | 179 -------------------
 pkgs/applications/gis/qgis/unwrapped.nix     |  86 ++++++---
 pkgs/top-level/all-packages.nix              |   2 +-
 5 files changed, 65 insertions(+), 252 deletions(-)
 delete mode 100644 pkgs/applications/gis/qgis/ltr.nix
 delete mode 100644 pkgs/applications/gis/qgis/unwrapped-ltr.nix

diff --git a/pkgs/applications/gis/qgis/default.nix b/pkgs/applications/gis/qgis/default.nix
index 8b19c70c3b4d..a1620df09e6d 100644
--- a/pkgs/applications/gis/qgis/default.nix
+++ b/pkgs/applications/gis/qgis/default.nix
@@ -3,12 +3,14 @@
 , nixosTests
 , symlinkJoin
 
-, extraPythonPackages ? (ps: [ ])
+, ltrRelease ? false
 
+, extraPythonPackages ? (ps: [ ])
 , libsForQt5
 }:
+
 let
-  qgis-unwrapped = libsForQt5.callPackage ./unwrapped.nix {  };
+  qgis-unwrapped = libsForQt5.callPackage ./unwrapped.nix { ltrRelease = ltrRelease; };
 in symlinkJoin rec {
 
   inherit (qgis-unwrapped) version;
@@ -37,6 +39,7 @@ in symlinkJoin rec {
   passthru = {
     unwrapped = qgis-unwrapped;
     tests.qgis = nixosTests.qgis;
+    tests.qgis-ltr = nixosTests.qgis-ltr;
   };
 
   meta = qgis-unwrapped.meta;
diff --git a/pkgs/applications/gis/qgis/ltr.nix b/pkgs/applications/gis/qgis/ltr.nix
deleted file mode 100644
index b551fe0a1e44..000000000000
--- a/pkgs/applications/gis/qgis/ltr.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib
-, makeWrapper
-, nixosTests
-, symlinkJoin
-
-, extraPythonPackages ? (ps: [ ])
-
-, libsForQt5
-}:
-let
-  qgis-ltr-unwrapped = libsForQt5.callPackage ./unwrapped-ltr.nix {  };
-in symlinkJoin rec {
-
-  inherit (qgis-ltr-unwrapped) version;
-  name = "qgis-${version}";
-
-  paths = [ qgis-ltr-unwrapped ];
-
-  nativeBuildInputs = [
-    makeWrapper
-    qgis-ltr-unwrapped.py.pkgs.wrapPython
-  ];
-
-  # extend to add to the python environment of QGIS without rebuilding QGIS application.
-  pythonInputs = qgis-ltr-unwrapped.pythonBuildInputs ++ (extraPythonPackages qgis-ltr-unwrapped.py.pkgs);
-
-  postBuild = ''
-    # unpackPhase
-
-    buildPythonPath "$pythonInputs"
-
-    wrapProgram $out/bin/qgis \
-      --prefix PATH : $program_PATH \
-      --set PYTHONPATH $program_PYTHONPATH
-  '';
-
-  passthru = {
-    unwrapped = qgis-ltr-unwrapped;
-    tests.qgis-ltr = nixosTests.qgis-ltr;
-  };
-
-  inherit (qgis-ltr-unwrapped) meta;
-}
diff --git a/pkgs/applications/gis/qgis/unwrapped-ltr.nix b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
deleted file mode 100644
index 24db81a27458..000000000000
--- a/pkgs/applications/gis/qgis/unwrapped-ltr.nix
+++ /dev/null
@@ -1,179 +0,0 @@
-{ lib
-, fetchFromGitHub
-, fetchpatch
-, makeWrapper
-, mkDerivation
-, substituteAll
-, wrapGAppsHook
-
-, withGrass ? true
-, withWebKit ? false
-
-, bison
-, cmake
-, exiv2
-, fcgi
-, flex
-, geos
-, grass
-, gsl
-, hdf5
-, libspatialindex
-, libspatialite
-, libzip
-, netcdf
-, ninja
-, openssl
-, pdal
-, postgresql
-, proj
-, protobuf
-, python3
-, qca-qt5
-, qscintilla
-, qt3d
-, qtbase
-, qtkeychain
-, qtlocation
-, qtsensors
-, qtserialport
-, qtwebkit
-, qtxmlpatterns
-, qwt
-, sqlite
-, txt2tags
-, zstd
-}:
-
-let
-
-  py = python3.override {
-    packageOverrides = self: super: {
-      pyqt5 = super.pyqt5.override {
-        withLocation = true;
-      };
-    };
-  };
-
-  pythonBuildInputs = with py.pkgs; [
-    chardet
-    gdal
-    jinja2
-    numpy
-    owslib
-    psycopg2
-    pygments
-    pyqt-builder
-    pyqt5
-    python-dateutil
-    pytz
-    pyyaml
-    qscintilla-qt5
-    requests
-    setuptools
-    sip
-    six
-    urllib3
-  ];
-in mkDerivation rec {
-  version = "3.28.11";
-  pname = "qgis-ltr-unwrapped";
-
-  src = fetchFromGitHub {
-    owner = "qgis";
-    repo = "QGIS";
-    rev = "final-${lib.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-3yV47GlIhYGR7+ZlPLQw1vy1x8xuJd5erUJO3Pw7L+g=";
-  };
-
-  passthru = {
-    inherit pythonBuildInputs;
-    inherit py;
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    wrapGAppsHook
-
-    bison
-    cmake
-    flex
-    ninja
-  ];
-
-  buildInputs = [
-    exiv2
-    fcgi
-    geos
-    gsl
-    hdf5
-    libspatialindex
-    libspatialite
-    libzip
-    netcdf
-    openssl
-    pdal
-    postgresql
-    proj
-    protobuf
-    qca-qt5
-    qscintilla
-    qt3d
-    qtbase
-    qtkeychain
-    qtlocation
-    qtsensors
-    qtserialport
-    qtxmlpatterns
-    qwt
-    sqlite
-    txt2tags
-    zstd
-  ] ++ lib.optional withGrass grass
-    ++ lib.optional withWebKit qtwebkit
-    ++ pythonBuildInputs;
-
-  patches = [
-    (substituteAll {
-      src = ./set-pyqt-package-dirs-ltr.patch;
-      pyQt5PackageDir = "${py.pkgs.pyqt5}/${py.pkgs.python.sitePackages}";
-      qsciPackageDir = "${py.pkgs.qscintilla-qt5}/${py.pkgs.python.sitePackages}";
-    })
-    (fetchpatch {
-      name = "qgis-3.28.9-exiv2-0.28.patch";
-      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/sci-geosciences/qgis/files/qgis-3.28.9-exiv2-0.28.patch?id=002882203ad6a2b08ce035a18b95844a9f4b85d0";
-      hash = "sha256-mPRo0A7ko4GCHJrfJ2Ls0dUKvkFtDmhKekI2CR9StMw=";
-    })
-  ];
-
-  cmakeFlags = [
-    "-DWITH_3D=True"
-    "-DWITH_PDAL=TRUE"
-    "-DENABLE_TESTS=False"
-  ] ++ lib.optional (!withWebKit) "-DWITH_QTWEBKIT=OFF"
-    ++ lib.optional withGrass (let
-        gmajor = lib.versions.major grass.version;
-        gminor = lib.versions.minor grass.version;
-      in "-DGRASS_PREFIX${gmajor}=${grass}/grass${gmajor}${gminor}"
-    );
-
-  dontWrapGApps = true; # wrapper params passed below
-
-  postFixup = lib.optionalString withGrass ''
-    # GRASS has to be availble on the command line even though we baked in
-    # the path at build time using GRASS_PREFIX.
-    # Using wrapGAppsHook also prevents file dialogs from crashing the program
-    # on non-NixOS.
-    wrapProgram $out/bin/qgis \
-      "''${gappsWrapperArgs[@]}" \
-      --prefix PATH : ${lib.makeBinPath [ grass ]}
-  '';
-
-  meta = with lib; {
-    description = "A Free and Open Source Geographic Information System";
-    homepage = "https://www.qgis.org";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; teams.geospatial.members ++ [ lsix ];
-    platforms = with platforms; linux;
-  };
-}
diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
index 8d01ce5f7a52..74cd66d030c9 100644
--- a/pkgs/applications/gis/qgis/unwrapped.nix
+++ b/pkgs/applications/gis/qgis/unwrapped.nix
@@ -7,6 +7,7 @@
 , wrapGAppsHook
 , wrapQtAppsHook
 
+, ltrRelease ? false
 , withGrass ? true
 , withWebKit ? false
 
@@ -76,15 +77,34 @@ let
     six
     urllib3
   ];
+
+  package =
+    if ltrRelease then
+      # LTR release
+      {
+        release  = "ltr";
+        version = "3.28.11";
+        pname = "qgis-ltr-unwrapped";
+        hash = "sha256-3yV47GlIhYGR7+ZlPLQw1vy1x8xuJd5erUJO3Pw7L+g=";
+      }
+    else
+      # latest release
+      {
+        release  = "latest";
+        version = "3.32.3";
+        pname = "qgis-unwrapped";
+        hash = "sha256-ge5ne22sDLKbrJk2vYQxpu3iRXSoOk9924c/RdtD3Nc=";
+      };
+
 in mkDerivation rec {
-  version = "3.32.3";
-  pname = "qgis-unwrapped";
+  version = package.version;
+  pname = package.pname;
 
   src = fetchFromGitHub {
     owner = "qgis";
     repo = "QGIS";
-    rev = "final-${lib.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-ge5ne22sDLKbrJk2vYQxpu3iRXSoOk9924c/RdtD3Nc=";
+    rev = "final-${lib.replaceStrings [ "." ] [ "_" ] package.version}";
+    hash = package.hash;
   };
 
   passthru = {
@@ -95,13 +115,12 @@ in mkDerivation rec {
   nativeBuildInputs = [
     makeWrapper
     wrapGAppsHook
-    wrapQtAppsHook
 
+    bison
     cmake
     flex
-    bison
     ninja
-  ];
+  ] ++ lib.optional (package.release == "latest") wrapQtAppsHook;
 
   buildInputs = [
     exiv2
@@ -124,7 +143,6 @@ in mkDerivation rec {
     qtbase
     qtkeychain
     qtlocation
-    qtmultimedia
     qtsensors
     qtserialport
     qtxmlpatterns
@@ -132,26 +150,40 @@ in mkDerivation rec {
     sqlite
     txt2tags
     zstd
-  ] ++ lib.optional withGrass grass
+  ] ++ lib.optional (package.release == "latest") qtmultimedia
+    ++ lib.optional withGrass grass
     ++ lib.optional withWebKit qtwebkit
     ++ pythonBuildInputs;
 
-  patches = [
-    (substituteAll {
-      src = ./set-pyqt-package-dirs.patch;
-      pyQt5PackageDir = "${py.pkgs.pyqt5}/${py.pkgs.python.sitePackages}";
-      qsciPackageDir = "${py.pkgs.qscintilla-qt5}/${py.pkgs.python.sitePackages}";
-    })
-    (fetchpatch {
-      name = "exiv2-0.28.patch";
-      url = "https://github.com/qgis/QGIS/commit/32f5418fc4f7bb2ee986dee1824ff2989c113a94.patch";
-      hash = "sha256-zWyf+kLro4ZyUJLX/nDjY0nLneTaI1DxHvRsvwoWq14=";
-    })
-  ];
+  patches = []
+    ++ lib.optional (package.release == "latest") [
+      (substituteAll {
+        src = ./set-pyqt-package-dirs.patch;
+        pyQt5PackageDir = "${py.pkgs.pyqt5}/${py.pkgs.python.sitePackages}";
+        qsciPackageDir = "${py.pkgs.qscintilla-qt5}/${py.pkgs.python.sitePackages}";
+      })
+      (fetchpatch {
+        name = "exiv2-0.28.patch";
+        url = "https://github.com/qgis/QGIS/commit/32f5418fc4f7bb2ee986dee1824ff2989c113a94.patch";
+        hash = "sha256-zWyf+kLro4ZyUJLX/nDjY0nLneTaI1DxHvRsvwoWq14=";
+      })
+    ]
+    ++ lib.optional (package.release == "ltr") [
+      (substituteAll {
+        src = ./set-pyqt-package-dirs-ltr.patch;
+        pyQt5PackageDir = "${py.pkgs.pyqt5}/${py.pkgs.python.sitePackages}";
+        qsciPackageDir = "${py.pkgs.qscintilla-qt5}/${py.pkgs.python.sitePackages}";
+      })
+      (fetchpatch {
+        name = "qgis-3.28.9-exiv2-0.28.patch";
+        url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/sci-geosciences/qgis/files/qgis-3.28.9-exiv2-0.28.patch?id=002882203ad6a2b08ce035a18b95844a9f4b85d0";
+        hash = "sha256-mPRo0A7ko4GCHJrfJ2Ls0dUKvkFtDmhKekI2CR9StMw=";
+      })
+    ];
 
   # Add path to Qt platform plugins
   # (offscreen is needed by "${APIS_SRC_DIR}/generate_console_pap.py")
-  preBuild = ''
+  preBuild = lib.optional (package.release == "latest") ''
     export QT_QPA_PLATFORM_PLUGIN_PATH=${qtbase.bin}/lib/qt-${qtbase.version}/plugins/platforms
   '';
 
@@ -166,17 +198,17 @@ in mkDerivation rec {
       in "-DGRASS_PREFIX${gmajor}=${grass}/grass${gmajor}${gminor}"
     );
 
-  qtWrapperArgs = [
+  qtWrapperArgs = lib.optional (package.release == "latest") [
     "--set QT_QPA_PLATFORM_PLUGIN_PATH ${qtbase.bin}/lib/qt-${qtbase.version}/plugins/platforms"
   ];
 
   dontWrapGApps = true; # wrapper params passed below
 
+  # GRASS has to be availble on the command line even though we baked in
+  # the path at build time using GRASS_PREFIX.
+  # Using wrapGAppsHook also prevents file dialogs from crashing the program
+  # on non-NixOS.
   postFixup = lib.optionalString withGrass ''
-    # GRASS has to be availble on the command line even though we baked in
-    # the path at build time using GRASS_PREFIX.
-    # Using wrapGAppsHook also prevents file dialogs from crashing the program
-    # on non-NixOS.
     wrapProgram $out/bin/qgis \
       "''${gappsWrapperArgs[@]}" \
       --prefix PATH : ${lib.makeBinPath [ grass ]}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60162397a854..dd3aee1832b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30420,7 +30420,7 @@ with pkgs;
 
   openorienteering-mapper = libsForQt5.callPackage ../applications/gis/openorienteering-mapper { };
 
-  qgis-ltr = callPackage ../applications/gis/qgis/ltr.nix { };
+  qgis-ltr = callPackage ../applications/gis/qgis { ltrRelease = true; };
 
   qgis = callPackage ../applications/gis/qgis { };
 
