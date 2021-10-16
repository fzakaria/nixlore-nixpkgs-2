From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python3Packages.pyside6{,-tools}: init at 6.2.0
Date: Sat, 16 Oct 2021 14:44:45 +0000
Message-ID: <141883.patch.4bdf5c54820e@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/4bdf5c54820e6625a0b9c55a3a2e0005a8beab22
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyside6-tools/default.nix  | 52 ++++++++++++
 .../remove_hacky_binary_copying.patch         | 50 +++++++++++
 .../python-modules/pyside6/default.nix        | 82 +++++++++++++++++++
 .../dont_ignore_optional_modules.patch        | 11 +++
 pkgs/development/python-modules/pyside6/res1  |  1 +
 .../python-modules/pyside6/test.nix           | 64 +++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 pkgs/top-level/python-packages.nix            |  8 ++
 8 files changed, 269 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyside6-tools/default.nix
 create mode 100644 pkgs/development/python-modules/pyside6-tools/remove_hacky_binary_copying.patch
 create mode 100644 pkgs/development/python-modules/pyside6/default.nix
 create mode 100644 pkgs/development/python-modules/pyside6/dont_ignore_optional_modules.patch
 create mode 120000 pkgs/development/python-modules/pyside6/res1
 create mode 100644 pkgs/development/python-modules/pyside6/test.nix

diff --git a/pkgs/development/python-modules/pyside6-tools/default.nix b/pkgs/development/python-modules/pyside6-tools/default.nix
new file mode 100644
index 000000000000..efa32c989da5
--- /dev/null
+++ b/pkgs/development/python-modules/pyside6-tools/default.nix
@@ -0,0 +1,52 @@
+{ buildPythonPackage, wrapPython, python, fetchurl, lib, stdenv, cmake, qt6,
+  shiboken6, pyside6 }:
+
+stdenv.mkDerivation rec {
+  pname = "pyside6-tools";
+
+  inherit (pyside6) version src;
+
+  patches = [
+    # Upstream has a crazy build system only geared towards producing binary
+    # wheels distributed via pypi.  For this, they copy the `uic` and `rcc`
+    # binaries to the wheel.
+    #./remove_hacky_binary_copying.patch
+  ];
+
+  postPatch = ''
+    cd $sourceRoot/${pname}
+  '';
+
+  nativeBuildInputs = [ cmake wrapPython ];
+  propagatedBuildInputs = [ shiboken6 pyside6 ];
+  buildInputs = [ python qt6.qtbase ];
+
+  cmakeFlags = [
+    "-DBUILD_TESTS=OFF"
+  ];
+
+  dontWrapQtApps = true;
+
+  # The upstream build system consists of a `setup.py` whichs builds three
+  # different python libraries and calls cmake as a subprocess.  We call cmake
+  # directly because that's easier to get working.  However, the `setup.py`
+  # build also creates a few wrapper scripts, which we replicate here:
+  postInstall = ''
+    rm $out/bin/pyside_tool.py
+
+    for tool in uic rcc; do
+      makeWrapper "$(command -v $tool)" $out/bin/pyside6-$tool --add-flags "-g python"
+    done
+  '';
+
+  postFixup = ''
+    wrapPythonPrograms
+  '';
+
+  meta = with lib; {
+    description = "pyside6 development tools";
+    license = licenses.gpl2;
+    homepage = "https://wiki.qt.io/Qt_for_Python";
+    maintainers = with maintainers; [ gebner ];
+  };
+}
diff --git a/pkgs/development/python-modules/pyside6-tools/remove_hacky_binary_copying.patch b/pkgs/development/python-modules/pyside6-tools/remove_hacky_binary_copying.patch
new file mode 100644
index 000000000000..19dd8aaf101c
--- /dev/null
+++ b/pkgs/development/python-modules/pyside6-tools/remove_hacky_binary_copying.patch
@@ -0,0 +1,50 @@
+--- pyside-setup-opensource-src-5.14.2/sources/pyside2-tools/CMakeLists.txt~	2020-07-17 10:51:14.498291075 +0200
++++ pyside-setup-opensource-src-5.14.2/sources/pyside2-tools/CMakeLists.txt	2020-07-17 10:52:20.165336508 +0200
+@@ -46,47 +46,6 @@
+     set(EXE_EXT "")
+ endif()
+ 
+-set(TOOLS_PATH "${_qt5Core_install_prefix}/bin")
+-set(UIC_PATH "${TOOLS_PATH}/uic${EXE_EXT}")
+-set(RCC_PATH "${TOOLS_PATH}/rcc${EXE_EXT}")
+-if (APPLE)
+-    set(DESIGNER_PATH "${TOOLS_PATH}/Designer.app")
+-else()
+-    set(DESIGNER_PATH "${TOOLS_PATH}/designer${EXE_EXT}")
+-endif()
+-
+-install(FILES "${UIC_PATH}"
+-        DESTINATION bin
+-        PERMISSIONS
+-        OWNER_EXECUTE OWNER_WRITE OWNER_READ
+-        GROUP_EXECUTE GROUP_READ
+-        WORLD_EXECUTE WORLD_READ)
+-
+-install(FILES "${RCC_PATH}"
+-        DESTINATION bin
+-        PERMISSIONS
+-        OWNER_EXECUTE OWNER_WRITE OWNER_READ
+-        GROUP_EXECUTE GROUP_READ
+-        WORLD_EXECUTE WORLD_READ)
+-
+-if (EXISTS ${DESIGNER_PATH})
+-    if (APPLE)
+-        install(DIRECTORY "${DESIGNER_PATH}"
+-                DESTINATION bin
+-                FILE_PERMISSIONS
+-                OWNER_EXECUTE OWNER_WRITE OWNER_READ
+-                GROUP_EXECUTE GROUP_READ
+-                WORLD_EXECUTE WORLD_READ)
+-    else()
+-        install(FILES "${DESIGNER_PATH}"
+-                DESTINATION bin
+-                PERMISSIONS
+-                OWNER_EXECUTE OWNER_WRITE OWNER_READ
+-                GROUP_EXECUTE GROUP_READ
+-                WORLD_EXECUTE WORLD_READ)
+-    endif()
+-endif()
+-
+ configure_file("${CMAKE_CURRENT_SOURCE_DIR}/cmake_uninstall.cmake"
+                "${CMAKE_CURRENT_BINARY_DIR}/cmake_uninstall.cmake"
+                IMMEDIATE @ONLY)
diff --git a/pkgs/development/python-modules/pyside6/default.nix b/pkgs/development/python-modules/pyside6/default.nix
new file mode 100644
index 000000000000..cff8a688eee9
--- /dev/null
+++ b/pkgs/development/python-modules/pyside6/default.nix
@@ -0,0 +1,82 @@
+{
+  buildPythonPackage,
+  python,
+  pythonPackages,
+  fetchurl,
+  lib,
+  cmake,
+  ninja,
+  qt6,
+  shiboken6,
+  llvmPackages_13,
+  callPackage,
+}: let
+  llvmPackages = llvmPackages_13;
+  stdenv = llvmPackages.stdenv;
+in
+  stdenv.mkDerivation rec {
+    pname = "pyside6";
+    version = "6.2.2";
+
+    src = fetchurl {
+      url = "https://download.qt.io/official_releases/QtForPython/pyside6/PySide6-${version}-src/pyside-setup-opensource-src-${version}.tar.xz";
+      sha256 = "cKdMfHyeWvRsrlsZQ7w5oTmcQzKzQtLEgQOhz+mYkag=";
+    };
+
+    patches = [
+      ./dont_ignore_optional_modules.patch
+    ];
+
+    postPatch = ''
+      cd sources/${pname}
+    '';
+
+    CLANG_INSTALL_DIR = llvmPackages.libclang.lib;
+
+    cmakeFlags = [
+      "-DBUILD_TESTS=OFF"
+    ];
+
+    #QT_LOGGING_RULES = "*.debug=true"; # debug
+
+    #ninjaFlags = [ "-j1" ]; # debug: disable parallel build
+
+    nativeBuildInputs = [cmake ninja python];
+
+    buildInputs =
+      (with pythonPackages; [
+        packaging
+        setuptools
+        wheel
+        numpy
+      ])
+      ++ [
+        python
+        llvmPackages.libclang
+        llvmPackages.libllvm
+      ];
+
+    propagatedBuildInputs = [
+      qt6.qtbase
+      shiboken6
+    ];
+
+    dontWrapQtApps = true;
+
+    postInstall = ''
+      cd ../../..
+      python setup.py egg_info --build-type=pyside6
+      cp -r PySide6.egg-info $out/${python.sitePackages}/
+    '';
+
+    passthru.tests = {
+      python-pyside6-hello = (callPackage ./test.nix {}).python-pyside6-hello;
+    };
+
+    meta = with lib; {
+      description = "LGPL-licensed Python bindings for Qt";
+      license = licenses.lgpl21;
+      homepage = "https://wiki.qt.io/Qt_for_Python";
+      maintainers = with maintainers; [];
+    };
+  }
diff --git a/pkgs/development/python-modules/pyside6/dont_ignore_optional_modules.patch b/pkgs/development/python-modules/pyside6/dont_ignore_optional_modules.patch
new file mode 100644
index 000000000000..64a1dd069ff6
--- /dev/null
+++ b/pkgs/development/python-modules/pyside6/dont_ignore_optional_modules.patch
@@ -0,0 +1,11 @@
+--- a/sources/pyside6/cmake/PySideHelpers.cmake
++++ b/sources/pyside6/cmake/PySideHelpers.cmake
+@@ -161,7 +161,7 @@
+     # If the module was found, and also the module path is the same as the
+     # Qt5Core base path, we will generate the list with the modules to be installed
+     set(looked_in_message ". Looked in: ${${_name_dir}}")
+-    if("${${_name_found}}" AND (("${found_basepath}" GREATER "0") OR ("${found_basepath}" EQUAL "0")))
++    if("${${_name_found}}")
+         message(STATUS "${module_state} module ${name} found (${ARGN})${looked_in_message}")
+         # record the shortnames for the tests
+         list(APPEND all_module_shortnames ${shortname})
diff --git a/pkgs/development/python-modules/pyside6/res1 b/pkgs/development/python-modules/pyside6/res1
new file mode 120000
index 000000000000..54812ab60175
--- /dev/null
+++ b/pkgs/development/python-modules/pyside6/res1
@@ -0,0 +1 @@
+/nix/store/c7wzpcvh8f3a5m74w23lyp53sna7ibh3-shiboken6-6.2.2
\ No newline at end of file
diff --git a/pkgs/development/python-modules/pyside6/test.nix b/pkgs/development/python-modules/pyside6/test.nix
new file mode 100644
index 000000000000..b849cc38c714
--- /dev/null
+++ b/pkgs/development/python-modules/pyside6/test.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  python3,
+  qt6,
+  fetchFromGitHub,
+}: {
+  python-pyside6-hello = python3.pkgs.buildPythonApplication rec {
+    pname = "python-pyside6-hello";
+    version = "0.0.1";
+
+    src = fetchFromGitHub {
+      owner = "GRomR1";
+      repo = "python-pyside6-hello";
+      rev = "1531b409168ff530300a7fed0c33387c635ff235";
+      sha256 = "Y12z8ex/WU/Bc55RidvylPh8wytL8mXMjSMHd433Yos=";
+    };
+
+    propagatedBuildInputs = with python3.pkgs; [
+      pyside6
+    ];
+
+    nativeBuildInputs = [qt6.wrapQtAppsHook];
+
+    postUnpack = ''
+      (
+      cd $sourceRoot
+
+      # add shebang line
+      (
+        echo '#! /usr/bin/env python3'
+        cat main.py
+      ) >${pname}
+      rm main.py
+
+      # add setup.py
+      cat >setup.py <<'EOF'
+      from setuptools import setup
+      setup(
+        name='${pname}',
+        version='${version}',
+        scripts=['${pname}'],
+
+        install_requires=['PySide6'],
+
+      )
+      EOF
+      )
+    '';
+
+    dontWrapQtApps = true;
+    makeWrapperArgs = [
+      "\${qtWrapperArgs[@]}"
+    ];
+
+    doCheck = false;
+
+    meta = with lib; {
+      description = "PySide6 Hello World app";
+      homepage = "https://github.com/GRomR1/python-pyside6-hello";
+      license = licenses.mit;
+      maintainers = with maintainers; [milahu];
+    };
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4899bf8a607f..3ec04dffe74b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19791,6 +19791,7 @@ with pkgs;
   qt6 = qt62;
   libsForQt6 = libsForQt62;
 
+
   qtscriptgenerator = callPackage ../development/libraries/qtscriptgenerator { };
 
   quark-engine = callPackage ../tools/security/quark-engine { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c3f0064f2b6f..247b06e1fd52 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7633,6 +7633,14 @@ in {
     inherit (pkgs) cmake ninja qt5;
   });
 
+  pyside6-tools = toPythonModule (callPackage ../development/python-modules/pyside6-tools {
+    inherit (pkgs) cmake qt6;
+  });
+
+  pyside6 = toPythonModule (callPackage ../development/python-modules/pyside6 {
+    inherit (pkgs) cmake ninja qt6;
+  });
+
   pyside = callPackage ../development/python-modules/pyside {
     inherit (pkgs) mesa;
   };
