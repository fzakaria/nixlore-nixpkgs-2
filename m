From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] wip it's all fscked
Date: Wed, 31 Aug 2022 00:24:50 +0000
Message-ID: <189042.patch.300f3573ca93@nixpkgs.nixlore.dev>
In-Reply-To: <189042@nixpkgs.nixlore.dev>
References: <189042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189042/commits/300f3573ca932cd4308d838843719c9c2a519a8b
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cura/default.nix       |  12 +-
 pkgs/applications/misc/curaengine/default.nix |  51 ++++++-
 .../development/libraries/clipper/default.nix |   4 +-
 .../libraries/libnest2d/default.nix           |  46 +++++-
 .../python-modules/libarcus/default.nix       |  54 +++++++
 .../python-modules/pynest2d/default.nix       |  36 ++++-
 .../python-modules/uranium/default.nix        |   4 +-
 .../conan/cmakedeps/cmake.jinja               |  93 ++++++++++++
 .../conan/cmakedeps/cmakerelease.jinja        | 136 ++++++++++++++++++
 .../conan/cmakedeps/cmaketargets.jinja        |  42 ++++++
 .../conan/cmakedeps/cmaketargetsdata.jinja    |  64 +++++++++
 .../conan/cmakedeps/cmakeversion.jinja        |  20 +++
 .../conan/cmakedeps/default.nix               |   0
 .../conan/cmakedeps/j2clicustom.py            |  39 +++++
 .../tools/build-managers/conan/default.nix    |   6 +-
 .../build-managers/conan/hooks/default.nix    |  13 ++
 ...ave-write-required-octave-packages-hook.sh |   6 +
 .../conan/withConanCMakeDepsFile.nix          |  94 ++++++++++++
 pkgs/top-level/all-packages.nix               |   4 +-
 19 files changed, 694 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/development/tools/build-managers/conan/cmakedeps/cmake.jinja
 create mode 100644 pkgs/development/tools/build-managers/conan/cmakedeps/cmakerelease.jinja
 create mode 100644 pkgs/development/tools/build-managers/conan/cmakedeps/cmaketargets.jinja
 create mode 100644 pkgs/development/tools/build-managers/conan/cmakedeps/cmaketargetsdata.jinja
 create mode 100644 pkgs/development/tools/build-managers/conan/cmakedeps/cmakeversion.jinja
 create mode 100644 pkgs/development/tools/build-managers/conan/cmakedeps/default.nix
 create mode 100644 pkgs/development/tools/build-managers/conan/cmakedeps/j2clicustom.py
 create mode 100644 pkgs/development/tools/build-managers/conan/hooks/default.nix
 create mode 100644 pkgs/development/tools/build-managers/conan/hooks/octave-write-required-octave-packages-hook.sh
 create mode 100644 pkgs/development/tools/build-managers/conan/withConanCMakeDepsFile.nix

diff --git a/pkgs/applications/misc/cura/default.nix b/pkgs/applications/misc/cura/default.nix
index 13c9ea5eabd2..dcada2a4fd03 100644
--- a/pkgs/applications/misc/cura/default.nix
+++ b/pkgs/applications/misc/cura/default.nix
@@ -1,7 +1,7 @@
-{ mkDerivation, lib, fetchFromGitHub, cmake, python3, qtbase,
- qtquickcontrols2, qtgraphicaleffects, curaengine, plugins ? [] }:
+{ stdenv, lib, fetchFromGitHub, cmake, python3, qtbase,
+ qtdeclarative, curaengine, plugins ? [], wrapQtAppsHook }:
 
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "cura";
   version = "5.1.0";
 
@@ -19,12 +19,12 @@ mkDerivation rec {
     sha256 = "sha256-BZHPyKZePBGqd8loiknE0qUoLJCUy6cxBII598Eilg4";
   };
 
-  buildInputs = [ qtbase qtquickcontrols2 qtgraphicaleffects ];
+  buildInputs = [ qtbase qtdeclarative ];
   propagatedBuildInputs = with python3.pkgs; [
     libsavitar numpy-stl pyserial requests uranium zeroconf pynest2d
-    sentry-sdk trimesh keyring pyqt6
+    sentry-sdk trimesh keyring pyqt6 pyclipper
   ] ++ plugins;
-  nativeBuildInputs = [ cmake python3.pkgs.wrapPython ];
+  nativeBuildInputs = [ cmake python3.pkgs.wrapPython wrapQtAppsHook ];
 
   cmakeFlags = [
     "-DURANIUM_DIR=${python3.pkgs.uranium.src}"
diff --git a/pkgs/applications/misc/curaengine/default.nix b/pkgs/applications/misc/curaengine/default.nix
index e0bb9883078d..8b494d6dd3d3 100644
--- a/pkgs/applications/misc/curaengine/default.nix
+++ b/pkgs/applications/misc/curaengine/default.nix
@@ -1,5 +1,8 @@
-{ lib, stdenv, fetchFromGitHub, cmake, libarcus, stb, protobuf }:
+{ lib, stdenv, fetchFromGitHub, cmake, libarcus, pkg-config, stb, protobuf, zlib, clipper, rapidjson, boost, conan }:
 
+let withConanCMakeDeps = conan.withConanCMakeDepsFile;
+arcus =
+    (withConanCMakeDeps {package = libarcus; pkg_name = "arcus"; aliases = ["arcus::libarcus"];lib_search="Arcus";}); in
 stdenv.mkDerivation rec {
   pname = "curaengine";
   version = "5.1.0";
@@ -11,16 +14,54 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-DCYJDcFwfMegiro/H925MZLFyWXzvXWyEQFHCQukQQI=";
   };
 
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ libarcus stb protobuf ];
+  nativeBuildInputs = [ pkg-config cmake ];
 
-  cmakeFlags = [ "-DCURA_ENGINE_VERSION=${version}" ];
+  buildInputs = [
+    (withConanCMakeDeps {package = clipper; pkg_name = "clipper"; lib_search="polyclipping";})
+    arcus
+    (withConanCMakeDeps {package = stb; version = "99999999999"; extra_includes="include/stb/"; })
+    protobuf
+    (withConanCMakeDeps {package = rapidjson;})
+    (withConanCMakeDeps {package = boost.dev;pkg_name = "Boost";})
+    zlib
+  ];
+
+  cmakeFlags = [
+    "-DCURA_ENGINE_VERSION=${version}"
+    "-DUSE_SYSTEM_LIBS=true"
+    "-Dprotobuf_MODULE_COMPATIBLE=on"
+    "-DCMAKE_DEBUG_TARGET_PROPERTIES=INTERFACE_INCLUDE_DIRECTORIES"
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DBUILD_SHARED_LIBS=ON"
+    # "--debug-output"
+    # "--check-system-vars"
+    # "--trace-expand"
+  ];
+
+  # NIX_CFLAGS_COMPILE="-I${stb}/include -I${}";
+  # NIX_LDFLAGS="-L${lib.getLib clipper}/lib -L${lib.getLib stb}/lib";
+
+  postPatch = ''
+    echo arcus = ${arcus}
+    echo $CMAKE_PREFIX_PATH
+    # echo ${builtins.concatStringsSep " " buildInputs}
+    # exit 1
+    # sed -i '2i include(CMakePackageConfigHelpers)' CMakeLists.txt
+    # sed -i '2i find_package(PkgConfig)' CMakeLists.txt
+    #sed -i 's|::libarcus|::arcus|' CMakeLists.txt
+    # sed -i 's|find_package(protobuf REQUIRED)|find_package(Protobuf 3.17.1 REQUIRED)|' CMakeLists.txt
+    # sed -i 's|find_package(clipper 6.4.2 REQUIRED)|find_library(clipper 6.4.2 REQUIRED NAMES polyclipping libpolyclipping)|g' CMakeLists.txt
+    # sed -i 's|find_package(rapidjson 1.1.0 REQUIRED)|find_package(rapidjson 1.1.0 REQUIRED NAMES RapidJSON rapidjson)|g' CMakeLists.txt
+    # sed -i 's|find_package(stb 20200203 REQUIRED)|find_library(stb REQUIRED NAMES stb)|g' CMakeLists.txt
+
+    grep -ri protobuf CMakeLists.txt
+  '';
 
   meta = with lib; {
     description = "A powerful, fast and robust engine for processing 3D models into 3D printing instruction";
     homepage = "https://github.com/Ultimaker/CuraEngine";
     license = licenses.agpl3Only;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ abbradar gebner ];
+    maintainers = with maintainers; [ abbradar gebner LunNova ];
   };
 }
diff --git a/pkgs/development/libraries/clipper/default.nix b/pkgs/development/libraries/clipper/default.nix
index 9eb34f6b6863..a2e4c5fa519b 100644
--- a/pkgs/development/libraries/clipper/default.nix
+++ b/pkgs/development/libraries/clipper/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, cmake, ninja, unzip }:
+{ lib, stdenv, fetchurl, cmake, ninja, unzip, pkg-config }:
 
 stdenv.mkDerivation rec {
   version = "6.4.2";
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ];
 
-  nativeBuildInputs = [ cmake ninja unzip ];
+  nativeBuildInputs = [ cmake ninja unzip pkg-config ];
 
   meta = with lib; {
     description = "A polygon and line clipping and offsetting library (C++, C#, Delphi)";
diff --git a/pkgs/development/libraries/libnest2d/default.nix b/pkgs/development/libraries/libnest2d/default.nix
index 4117b38e1d9b..393898f586a2 100644
--- a/pkgs/development/libraries/libnest2d/default.nix
+++ b/pkgs/development/libraries/libnest2d/default.nix
@@ -1,7 +1,9 @@
-{ lib, stdenv, fetchFromGitHub, cmake, clipper, nlopt, boost, python3 }:
+{ lib, stdenv, fetchFromGitHub, cmake, clipper, nlopt, boost, conan }:
 
+let withConanCMakeDeps = conan.withConanCMakeDepsFile;
+in
 stdenv.mkDerivation rec {
-  version = "4.12.0";
+  version = "5.1.0";
   pname = "libnest2d";
 
   # This revision is waiting to be merged upstream
@@ -10,15 +12,47 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "Ultimaker";
     repo = "libnest2d";
-    rev = "31391fd173249ad9b906390058e13b09238fadc8";
-    sha256 = "1hzqi4z55x76rss3xk7hfqhy9hcaq2jaav5jqxa1aqmbvarr2gla";
+    rev = version;
+    hash = "sha256-m/ekKwkf4886tqOVIcNnUeBQtWreGFO/nx25usbAnDk=";
   };
 
-  propagatedBuildInputs = [ clipper nlopt boost ];
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=ON"
+    "-DLIBNEST2D_HEADER_ONLY=OFF"
+  ];
+
+  propagatedBuildInputs = [
+    (withConanCMakeDeps {package = clipper; pkg_name = "clipper"; lib_search="polyclipping";})
+    nlopt boost
+  ];
   nativeBuildInputs = [ cmake ];
 
   CLIPPER_PATH = "${clipper.out}";
-  cmakeFlags = [ "-DLIBNEST2D_HEADER_ONLY=OFF" ];
+
+  postPatch = ''
+  echo '
+  install(TARGETS libnest2d libnest2d_headeronly ''${LIBNAME}
+  EXPORT ''${PROJECT_NAME}Targets
+  RUNTIME DESTINATION bin
+  ARCHIVE DESTINATION lib
+  LIBRARY DESTINATION lib
+  INCLUDES DESTINATION include)
+  ' >> CMakeLists.txt;
+  '';
+
+  postInstall = ''
+  cp -r ../include/ $out/
+  mkdir -p $out/include/libnest2d/
+  exists() {
+      [ -e "$1" ]
+  }
+  ls -R .
+  for dir in . ..; do
+    if exists $dir/src/*.{h,hpp}; then
+      cp $dir/src/*.{h,hpp} $out/include/libnest2d/
+    fi
+  done
+  '';
 
   meta = with lib; {
     description =
diff --git a/pkgs/development/python-modules/libarcus/default.nix b/pkgs/development/python-modules/libarcus/default.nix
index dd8a93943bc7..5eb874575401 100644
--- a/pkgs/development/python-modules/libarcus/default.nix
+++ b/pkgs/development/python-modules/libarcus/default.nix
@@ -22,10 +22,15 @@ buildPythonPackage rec {
 
   cmakeFlags = [
     "-DPython_SITELIB_LOCAL=${python.sitePackages}"
+    "-DARCUS_VERSION=${version}"
+    "-DBUILD_SHARED_LIBS=ON"
   ];
 
   postPatch = ''
+    sed -i '2i include(CMakePackageConfigHelpers)' CMakeLists.txt
     sed -i '2i find_package(PkgConfig)' CMakeLists.txt
+    sed -i '2i include(GenerateExportHeader)' CMakeLists.txt
+
     sed -i 's|find_package(cpython REQUIRED)|pkg_check_modules(python REQUIRED IMPORTED_TARGET python)|' CMakeLists.txt
     sed -i 's|cpython::cpython|PkgConfig::python|g' CMakeLists.txt
     cat CMakeLists.txt
@@ -35,6 +40,55 @@ buildPythonPackage rec {
       ${j2cli}/bin/j2 pyproject.toml.jinja -o pyproject.toml
     ln -s cmake/CMakeBuilder.py CMakeBuilder.py
     ${sip}/bin/sip-build --pep484-pyi --no-protected-is-public # -y pyArcus.pyi
+
+    echo '
+    generate_export_header(Arcus
+        EXPORT_FILE_NAME src/ArcusExport.h
+    )
+    include_directories(''${CMAKE_BINARY_DIR}/src)
+
+    install(TARGETS Arcus
+        EXPORT Arcus-targets
+        RUNTIME DESTINATION ''${CMAKE_INSTALL_BINDIR}
+        LIBRARY DESTINATION ''${CMAKE_INSTALL_LIBDIR}
+        ARCHIVE DESTINATION ''${CMAKE_INSTALL_LIBDIR}
+        PUBLIC_HEADER DESTINATION ''${CMAKE_INSTALL_INCLUDEDIR}/Arcus
+    )
+
+    install(EXPORT Arcus-targets
+        DESTINATION ''${CMAKE_INSTALL_LIBDIR}/cmake/Arcus
+    )'  >> CMakeLists.txt
+    # echo '
+    # install(TARGETS Arcus
+    #     EXPORT Arcus-targets
+    #     RUNTIME DESTINATION ''${CMAKE_INSTALL_BINDIR}
+    #     LIBRARY DESTINATION ''${CMAKE_INSTALL_LIBDIR}
+    #     ARCHIVE DESTINATION ''${CMAKE_INSTALL_LIBDIR}
+    #     PUBLIC_HEADER DESTINATION ''${CMAKE_INSTALL_INCLUDEDIR}/Arcus
+    # )
+
+    # install(EXPORT Arcus-targets
+    #     DESTINATION ''${CMAKE_INSTALL_LIBDIR}/cmake/Arcus
+    # )
+    # configure_package_config_file(ArcusConfig.cmake.in ''${CMAKE_BINARY_DIR}/arcusConfig.cmake INSTALL_DESTINATION ''${CMAKE_INSTALL_LIBDIR}/cmake/Arcus)
+    # write_basic_package_version_file(''${CMAKE_BINARY_DIR}/arcusConfigVersion.cmake VERSION ''${ARCUS_VERSION} COMPATIBILITY SameMajorVersion)
+
+    # install(FILES
+    #     ''${CMAKE_BINARY_DIR}/arcusConfig.cmake
+    #     ''${CMAKE_BINARY_DIR}/arcusConfigVersion.cmake
+    #     DESTINATION ''${CMAKE_INSTALL_LIBDIR}/cmake/arcus
+    # )' >> CMakeLists.txt
+  '';
+
+  postInstall = ''
+  mkdir -p $out/include/Arcus/
+  for dir in . ..; do
+    cp $dir/src/*.h $out/include/Arcus/
+  done
+  cp -r ../arcus_include/Arcus/* $out/include/Arcus/
+  ls -R $out
+  ls -R .
+  #die
   '';
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/pynest2d/default.nix b/pkgs/development/python-modules/pynest2d/default.nix
index dd290ad5782a..606e4abd991f 100644
--- a/pkgs/development/python-modules/pynest2d/default.nix
+++ b/pkgs/development/python-modules/pynest2d/default.nix
@@ -1,8 +1,11 @@
 { lib, buildPythonPackage, fetchFromGitHub, python, cmake
-, libnest2d, sip_4, clipper }:
+, libnest2d, sip, clipper, conan, pkg-config, j2cli }:
 
+
+let withConanCMakeDeps = conan.withConanCMakeDepsFile;
+in
 buildPythonPackage rec {
-  version = "4.12.0";
+  version = "5.1.0";
   pname = "pynest2d";
   format = "other";
 
@@ -10,16 +13,39 @@ buildPythonPackage rec {
     owner = "Ultimaker";
     repo = "pynest2d";
     rev = version;
-    sha256 = "sha256-QQdTDhO4i9NVhegGTmdEQSNv3gooaZzTX/Rv86h3GEo=";
+    sha256 = "sha256-ye5SJUt0WCI2z/kYt7kOQSeqlsaDz/L0Tq4DTAiUPuo=";
   };
 
-  propagatedBuildInputs = [ libnest2d sip_4 clipper ];
-  nativeBuildInputs = [ cmake ];
+  propagatedBuildInputs = [
+    (withConanCMakeDeps {package = libnest2d; lib_search="nest2d_clipper_nlopt";})
+    sip
+    (withConanCMakeDeps {package = clipper; pkg_name = "clipper"; lib_search="polyclipping";})
+  ];
+  nativeBuildInputs = [ cmake pkg-config sip j2cli ];
+
+  cmakeFlags = [
+    "-DPython_SITELIB_LOCAL=${python.sitePackages}"
+    #"-DPython_SITEARCH=${placeholder "out"}/${python.sitePackages}"
+    "-DBUILD_SHARED_LIBS=ON"
+    "-DLIBNEST2D_HEADER_ONLY=OFF"
+  ];
 
   CLIPPER_PATH = "${clipper.out}";
 
   postPatch = ''
+    sed -i '2i include(CMakePackageConfigHelpers)' CMakeLists.txt
+    sed -i '2i find_package(PkgConfig)' CMakeLists.txt
+    sed -i '2i include(GenerateExportHeader)' CMakeLists.txt
+     sed -i 's|find_package(cpython ''${Python_VERSION} REQUIRED)|pkg_check_modules(python REQUIRED IMPORTED_TARGET python)|' CMakeLists.txt
+    sed -i 's|cpython::cpython|PkgConfig::python|g' CMakeLists.txt
      sed -i 's#''${Python3_SITEARCH}#${placeholder "out"}/${python.sitePackages}#' cmake/SIPMacros.cmake
+
+
+    mkdir -p build/pynest2d/
+    module_name=pynest2d sip_dir=$(pwd)/src sip_include_dirs=$(pwd)/src build_dir=$(pwd)/build/pynest2d/ \
+      j2 pyproject.toml.jinja -o pyproject.toml
+    ln -s cmake/CMakeBuilder.py CMakeBuilder.py
+    sip-build --pep484-pyi --no-protected-is-public
    '';
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/uranium/default.nix b/pkgs/development/python-modules/uranium/default.nix
index 599432ea6956..372270f18fac 100644
--- a/pkgs/development/python-modules/uranium/default.nix
+++ b/pkgs/development/python-modules/uranium/default.nix
@@ -1,5 +1,5 @@
 { lib, buildPythonPackage, fetchFromGitHub, python, cmake
-, pyqt5, numpy, scipy, shapely, libarcus, cryptography, doxygen, gettext, pythonOlder }:
+, pyqt6, numpy, scipy, shapely, libarcus, cryptography, doxygen, gettext, pythonOlder }:
 
 buildPythonPackage rec {
   version = "5.1.0";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   ];
 
   buildInputs = [ python gettext ];
-  propagatedBuildInputs = [ pyqt5 numpy scipy shapely libarcus cryptography ];
+  propagatedBuildInputs = [ pyqt6 numpy scipy shapely libarcus cryptography ];
   nativeBuildInputs = [ cmake doxygen ];
 
   postPatch = ''
diff --git a/pkgs/development/tools/build-managers/conan/cmakedeps/cmake.jinja b/pkgs/development/tools/build-managers/conan/cmakedeps/cmake.jinja
new file mode 100644
index 000000000000..2c8be2a18f37
--- /dev/null
+++ b/pkgs/development/tools/build-managers/conan/cmakedeps/cmake.jinja
@@ -0,0 +1,93 @@
+########## MACROS ###########################################################################
+#############################################################################################
+# Requires CMake > 3.15
+if(${CMAKE_VERSION} VERSION_LESS "3.15")
+    message(FATAL_ERROR "The 'CMakeDeps' generator only works with CMake >= 3.15")
+endif()
+#include(${CMAKE_CURRENT_LIST_DIR}/cmakedeps_macros.cmake)
+function(conan_package_library_targets libraries package_libdir deps_target out_libraries_target config package_name)
+    set(_out_libraries "")
+    set(_out_libraries_target "")
+    set(_CONAN_ACTUAL_TARGETS "")
+    foreach(_LIBRARY_NAME ${libraries})
+        find_library(CONAN_FOUND_LIBRARY NAMES ${_LIBRARY_NAME} PATHS ${package_libdir}
+                    NO_DEFAULT_PATH NO_CMAKE_FIND_ROOT_PATH)
+        if(CONAN_FOUND_LIBRARY)
+            message(STATUS "Conan: Library ${_LIBRARY_NAME} found ${CONAN_FOUND_LIBRARY}")
+            # Create a micro-target for each lib/a found
+            # Allow only some characters for the target name
+            string(REGEX REPLACE "[^A-Za-z0-9.+_-]" "_" _LIBRARY_NAME ${_LIBRARY_NAME})
+            set(_LIB_NAME CONAN_LIB::${package_name}_${_LIBRARY_NAME})
+            if(NOT TARGET ${_LIB_NAME})
+                # Create a micro-target for each lib/a found
+                add_library(${_LIB_NAME} UNKNOWN IMPORTED)
+            endif()
+            # Enable configuration only when it is available to avoid missing configs
+            set_property(TARGET ${_LIB_NAME} APPEND PROPERTY IMPORTED_CONFIGURATIONS ${config})
+            # Link library file
+            set_target_properties(${_LIB_NAME} PROPERTIES IMPORTED_LOCATION_${config} ${CONAN_FOUND_LIBRARY})
+            list(APPEND _CONAN_ACTUAL_TARGETS ${_LIB_NAME})
+            list(APPEND _out_libraries_target ${_LIB_NAME})
+            message(VERBOSE "Conan: Found: ${CONAN_FOUND_LIBRARY}")
+        else()
+            message(FATAL_ERROR "Library '${_LIBRARY_NAME}' not found in package. If '${_LIBRARY_NAME}' is a system library, declare it with 'cpp_info.system_libs' property")
+        endif()
+        unset(CONAN_FOUND_LIBRARY CACHE)
+    endforeach()
+    # Add the dependencies target for all the imported libraries
+    foreach(_CONAN_ACTUAL_TARGET ${_CONAN_ACTUAL_TARGETS})
+        set_property(TARGET ${_CONAN_ACTUAL_TARGET} PROPERTY INTERFACE_LINK_LIBRARIES ${deps_target} APPEND)
+    endforeach()
+    # ONLY FOR DEBUGGING PURPOSES
+    foreach(_CONAN_ACTUAL_TARGET ${_CONAN_ACTUAL_TARGETS})
+        get_target_property(linked_libs ${_CONAN_ACTUAL_TARGET} INTERFACE_LINK_LIBRARIES)
+        message(STATUS "Target Properties: ${_CONAN_ACTUAL_TARGET} INTERFACE_LINK_LIBRARIES ='${linked_libs}'")
+    endforeach()
+    set(${out_libraries_target} ${_out_libraries_target} PARENT_SCOPE)
+endfunction()
+include(${CMAKE_CURRENT_LIST_DIR}/{{ targets_include_file }})
+include(CMakeFindDependencyMacro)
+get_property(isMultiConfig GLOBAL PROPERTY GENERATOR_IS_MULTI_CONFIG)
+           if(NOT isMultiConfig AND NOT CMAKE_BUILD_TYPE)
+               message(FATAL_ERROR "Please, set the CMAKE_BUILD_TYPE variable when calling to CMake "
+                                   "adding the '-DCMAKE_BUILD_TYPE=<build_type>' argument.")
+           endif()
+#check_build_type_defined()
+foreach(_DEPENDENCY {{ '${' + pkg_name + '_FIND_DEPENDENCY_NAMES' + '}' }} )
+    # Check that we have not already called a find_package with the transitive dependency
+    if(NOT {{ '${_DEPENDENCY}' }}_FOUND)
+        find_dependency({{ '${_DEPENDENCY}' }} REQUIRED ${${_DEPENDENCY}_FIND_MODE})
+    endif()
+endforeach()
+set({{ file_name }}_VERSION_STRING "{{ version }}")
+set({{ file_name }}_INCLUDE_DIRS {{ '${' + pkg_name + '_INCLUDE_DIRS' + config_suffix + '}' }} )
+set({{ file_name }}_INCLUDE_DIR {{ '${' + pkg_name + '_INCLUDE_DIRS' + config_suffix + '}' }} )
+set({{ file_name }}_LIBRARIES {{ '${' + pkg_name + '_LIBRARIES' + config_suffix + '}' }} )
+set({{ file_name }}_DEFINITIONS {{ '${' + pkg_name + '_DEFINITIONS' + config_suffix + '}' }} )
+# Only the first installed configuration is included to avoid the collision
+foreach(_BUILD_MODULE {{ '${' + pkg_name + '_BUILD_MODULES_PATHS' + config_suffix + '}' }} )
+    message(STATUS "Conan: Including build module from '${_BUILD_MODULE}'")
+    include({{ '${_BUILD_MODULE}' }})
+endforeach()
+{% if check_components_exist %}
+# Check that the specified components in the find_package(Foo COMPONENTS x y z) are there
+# This is the variable filled by CMake with the requested components in find_package
+if({{ file_name }}_FIND_COMPONENTS)
+    foreach(_FIND_COMPONENT {{ '${'+file_name+'_FIND_COMPONENTS}' }})
+        if (TARGET ${_FIND_COMPONENT})
+            message(STATUS "Conan: Component '${_FIND_COMPONENT}' found in package '{{ pkg_name }}'")
+        else()
+            message(FATAL_ERROR "Conan: Component '${_FIND_COMPONENT}' NOT found in package '{{ pkg_name }}'")
+        endif()
+    endforeach()
+endif()
+{% endif %}
+{% if is_module %}
+include(FindPackageHandleStandardArgs)
+set({{ file_name }}_FOUND 1)
+set({{ file_name }}_VERSION "{{ version }}")
+find_package_handle_standard_args({{ file_name }}
+                                    REQUIRED_VARS {{ file_name }}_VERSION
+                                    VERSION_VAR {{ file_name }}_VERSION)
+mark_as_advanced({{ file_name }}_FOUND {{ file_name }}_VERSION)
+{% endif %}
diff --git a/pkgs/development/tools/build-managers/conan/cmakedeps/cmakerelease.jinja b/pkgs/development/tools/build-managers/conan/cmakedeps/cmakerelease.jinja
new file mode 100644
index 000000000000..a559d52b9582
--- /dev/null
+++ b/pkgs/development/tools/build-managers/conan/cmakedeps/cmakerelease.jinja
@@ -0,0 +1,136 @@
+# Avoid multiple calls to find_package to append duplicated properties to the targets
+include_guard()
+{%- macro tvalue(pkg_name, comp_name, var, config_suffix) -%}
+    {{'${'+pkg_name+'_'+comp_name+'_'+var+config_suffix+'}'}}
+{%- endmacro -%}
+########### VARIABLES #######################################################################
+#############################################################################################
+set({{ pkg_name }}_COMPILE_OPTIONS{{ config_suffix }}
+    "$<$<COMPILE_LANGUAGE:CXX>{{ ':${' }}{{ pkg_name }}_COMPILE_OPTIONS_CXX{{ config_suffix }}}>"
+    "$<$<COMPILE_LANGUAGE:C>{{ ':${' }}{{ pkg_name }}_COMPILE_OPTIONS_C{{ config_suffix }}}>")
+set({{ pkg_name }}_LINKER_FLAGS{{ config_suffix }}
+    "$<$<STREQUAL{{ ':$' }}<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>{{ ':${' }}{{ pkg_name }}_SHARED_LINK_FLAGS{{ config_suffix }}}>"
+    "$<$<STREQUAL{{ ':$' }}<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>{{ ':${' }}{{ pkg_name }}_SHARED_LINK_FLAGS{{ config_suffix }}}>"
+    "$<$<STREQUAL{{ ':$' }}<TARGET_PROPERTY:TYPE>,EXECUTABLE>{{ ':${' }}{{ pkg_name }}_EXE_LINK_FLAGS{{ config_suffix }}}>")
+set({{ pkg_name }}_FRAMEWORKS_FOUND{{ config_suffix }} "") # Will be filled later
+#conan_find_apple_frameworks({{ pkg_name }}_FRAMEWORKS_FOUND{{ config_suffix }} "{{ '${' }}{{ pkg_name }}_FRAMEWORKS{{ config_suffix }}}" "{{ '${' }}{{ pkg_name }}_FRAMEWORK_DIRS{{ config_suffix }}}")
+set({{ pkg_name }}_LIBRARIES_TARGETS{{ config_suffix }} "") # Will be filled later
+######## Create an interface target to contain all the dependencies (frameworks, system and conan deps)
+if(NOT TARGET {{ pkg_name+'_DEPS_TARGET'}})
+    add_library({{ pkg_name+'_DEPS_TARGET'}} INTERFACE)
+endif()
+set_property(TARGET {{ pkg_name + '_DEPS_TARGET'}}
+                PROPERTY INTERFACE_LINK_LIBRARIES
+                $<$<CONFIG:{{configuration}}>:{{ '${'+pkg_name+'_FRAMEWORKS_FOUND'+config_suffix+'}' }}>
+                $<$<CONFIG:{{configuration}}>:{{ '${'+pkg_name+'_SYSTEM_LIBS'+config_suffix+'}' }}>
+                $<$<CONFIG:{{configuration}}>:{{ deps_targets_names }}>
+                APPEND)
+####### Find the libraries declared in cpp_info.libs, create an IMPORTED target for each one and link the
+####### {{pkg_name}}_DEPS_TARGET to all of them
+conan_package_library_targets("{{ '${' }}{{ pkg_name }}_LIBS{{ config_suffix }}}"    # libraries
+                                "{{ '${' }}{{ pkg_name }}_LIB_DIRS{{ config_suffix }}}" # package_libdir
+                                {{ pkg_name + '_DEPS_TARGET'}}
+                                {{ pkg_name }}_LIBRARIES_TARGETS  # out_libraries_targets
+                                "{{ config }}" # DEBUG, RELEASE ...
+                                "{{ pkg_name }}")    # package_name
+# FIXME: What is the result of this for multi-config? All configs adding themselves to path?
+set(CMAKE_MODULE_PATH {{ '${' }}{{ pkg_name }}_BUILD_DIRS{{ config_suffix }}} {{ '${' }}CMAKE_MODULE_PATH})
+set(CMAKE_PREFIX_PATH {{ '${' }}{{ pkg_name }}_BUILD_DIRS{{ config_suffix }}} {{ '${' }}CMAKE_PREFIX_PATH})
+{% if not components_names %}
+########## GLOBAL TARGET PROPERTIES {{ configuration }} ########################################
+    set_property(TARGET {{root_target_name}}
+                    PROPERTY INTERFACE_LINK_LIBRARIES
+                    $<$<CONFIG:{{configuration}}>:{{ '${'+pkg_name+'_OBJECTS'+config_suffix+'}' }}>
+                    ${{'{'}}{{pkg_name}}_LIBRARIES_TARGETS}
+                    APPEND)
+    message(STATUS "Conan: {{pkg_name}} set TARGET {{root_target_name}} INTERFACE_LINK_LIBRARIES $<$<CONFIG:{{configuration}}>:{{ '${'+pkg_name+'_OBJECTS'+config_suffix+'}' }}> ${{'{'}}{{pkg_name}}_LIBRARIES_TARGETS}")
+    if("{{ '${' }}{{ pkg_name }}_LIBS{{ config_suffix }}}" STREQUAL "")
+        # If the package is not declaring any "cpp_info.libs" the package deps, system libs,
+        # frameworks etc are not linked to the imported targets and we need to do it to the
+        # global target
+        set_property(TARGET {{root_target_name}}
+                        PROPERTY INTERFACE_LINK_LIBRARIES
+                        {{pkg_name}}_DEPS_TARGET
+                        APPEND)
+    endif()
+    set_property(TARGET {{root_target_name}}
+                    PROPERTY INTERFACE_LINK_OPTIONS
+                    $<$<CONFIG:{{configuration}}>:${{'{'}}{{pkg_name}}_LINKER_FLAGS{{config_suffix}}}> APPEND)
+    set_property(TARGET {{root_target_name}}
+                    PROPERTY INTERFACE_INCLUDE_DIRECTORIES
+                    $<$<CONFIG:{{configuration}}>:${{'{'}}{{pkg_name}}_INCLUDE_DIRS{{config_suffix}}}> APPEND)
+    set_property(TARGET {{root_target_name}}
+                    PROPERTY INTERFACE_COMPILE_DEFINITIONS
+                    $<$<CONFIG:{{configuration}}>:${{'{'}}{{pkg_name}}_COMPILE_DEFINITIONS{{config_suffix}}}> APPEND)
+    set_property(TARGET {{root_target_name}}
+                    PROPERTY INTERFACE_COMPILE_OPTIONS
+                    $<$<CONFIG:{{configuration}}>:${{'{'}}{{pkg_name}}_COMPILE_OPTIONS{{config_suffix}}}> APPEND)
+    {%- if set_interface_link_directories %}
+    # This is only used for '#pragma comment(lib, "foo")' (automatic link)
+    set_property(TARGET {{root_target_name}}
+                    PROPERTY INTERFACE_LINK_DIRECTORIES
+                    $<$<CONFIG:{{configuration}}>:${{'{'}}{{pkg_name}}_LIB_DIRS{{config_suffix}}}> APPEND)
+    {%- endif %}
+{%- else %}
+########## COMPONENTS TARGET PROPERTIES {{ configuration }} ########################################
+    {%- for comp_variable_name, comp_target_name in components_names %}
+    ########## COMPONENT {{ comp_target_name }} #############
+        set({{ pkg_name }}_{{ comp_variable_name }}_FRAMEWORKS_FOUND{{ config_suffix }} "")
+        #conan_find_apple_frameworks({{ pkg_name }}_{{ comp_variable_name }}_FRAMEWORKS_FOUND{{ config_suffix }} "{{ '${'+pkg_name+'_'+comp_variable_name+'_FRAMEWORKS'+config_suffix+'}' }}" "{{ '${'+pkg_name+'_'+comp_variable_name+'_FRAMEWORK_DIRS'+config_suffix+'}' }}")
+        set({{ pkg_name }}_{{ comp_variable_name }}_LIBRARIES_TARGETS "")
+        ######## Create an interface target to contain all the dependencies (frameworks, system and conan deps)
+        if(NOT TARGET {{ pkg_name + '_' + comp_variable_name + '_DEPS_TARGET'}})
+            add_library({{ pkg_name + '_' + comp_variable_name + '_DEPS_TARGET'}} INTERFACE)
+        endif()
+        set_property(TARGET {{ pkg_name + '_' + comp_variable_name + '_DEPS_TARGET'}}
+                        PROPERTY INTERFACE_LINK_LIBRARIES
+                        $<$<CONFIG:{{configuration}}>:{{ '${'+pkg_name+'_'+comp_variable_name+'_FRAMEWORKS_FOUND'+config_suffix+'}' }}>
+                        $<$<CONFIG:{{configuration}}>:{{ '${'+pkg_name+'_'+comp_variable_name+'_SYSTEM_LIBS'+config_suffix+'}' }}>
+                        $<$<CONFIG:{{configuration}}>:{{ '${'+pkg_name+'_'+comp_variable_name+'_DEPENDENCIES'+config_suffix+'}' }}>
+                        APPEND)
+        ####### Find the libraries declared in cpp_info.component["xxx"].libs,
+        ####### create an IMPORTED target for each one and link the '{{pkg_name}}_{{comp_variable_name}}_DEPS_TARGET' to all of them
+        conan_package_library_targets("{{ '${'+pkg_name+'_'+comp_variable_name+'_LIBS'+config_suffix+'}' }}"
+                                        "{{ '${'+pkg_name+'_'+comp_variable_name+'_LIB_DIRS'+config_suffix+'}' }}"
+                                        {{ pkg_name + '_' + comp_variable_name + '_DEPS_TARGET'}}
+                                        {{ pkg_name }}_{{ comp_variable_name }}_LIBRARIES_TARGETS
+                                        "{{ config }}" # DEBUG, RELEASE...
+                                        "{{ pkg_name }}_{{ comp_variable_name }}")
+        ########## TARGET PROPERTIES #####################################
+        set_property(TARGET {{comp_target_name}}
+                        PROPERTY INTERFACE_LINK_LIBRARIES
+                        $<$<CONFIG:{{configuration}}>:{{ '${'+pkg_name+'_'+comp_variable_name+'_OBJECTS'+config_suffix+'}' }}>
+                        ${{'{'}}{{pkg_name}}_{{comp_variable_name}}_LIBRARIES_TARGETS}
+                        APPEND)
+        if("{{ '${' }}{{ pkg_name }}_{{comp_variable_name}}_LIBS{{ config_suffix }}}" STREQUAL "")
+            # If the component is not declaring any "cpp_info.components['foo'].libs" the system, frameworks etc are not
+            # linked to the imported targets and we need to do it to the global target
+            set_property(TARGET {{comp_target_name}}
+                            PROPERTY INTERFACE_LINK_LIBRARIES
+                            {{pkg_name}}_{{comp_variable_name}}_DEPS_TARGET
+                            APPEND)
+        endif()
+        set_property(TARGET {{ comp_target_name }} PROPERTY INTERFACE_LINK_OPTIONS
+                        $<$<CONFIG:{{ configuration }}>:{{tvalue(pkg_name, comp_variable_name, 'LINKER_FLAGS', config_suffix)}}> APPEND)
+        set_property(TARGET {{ comp_target_name }} PROPERTY INTERFACE_INCLUDE_DIRECTORIES
+                        $<$<CONFIG:{{ configuration }}>:{{tvalue(pkg_name, comp_variable_name, 'INCLUDE_DIRS', config_suffix)}}> APPEND)
+        set_property(TARGET {{ comp_target_name }} PROPERTY INTERFACE_COMPILE_DEFINITIONS
+                        $<$<CONFIG:{{ configuration }}>:{{tvalue(pkg_name, comp_variable_name, 'COMPILE_DEFINITIONS', config_suffix)}}> APPEND)
+        set_property(TARGET {{ comp_target_name }} PROPERTY INTERFACE_COMPILE_OPTIONS
+                        $<$<CONFIG:{{ configuration }}>:
+                        {{tvalue(pkg_name, comp_variable_name, 'COMPILE_OPTIONS_C', config_suffix)}}
+                        {{tvalue(pkg_name, comp_variable_name, 'COMPILE_OPTIONS_CXX', config_suffix)}}> APPEND)
+        set({{ pkg_name }}_{{ comp_variable_name }}_TARGET_PROPERTIES TRUE)
+        {%- if set_interface_link_directories %}
+        # This is only used for '#pragma comment(lib, "foo")' (automatic link)
+        set_property(TARGET {{ comp_target_name }} PROPERTY INTERFACE_LINK_DIRECTORIES
+                        $<$<CONFIG:{{ configuration }}>:{{tvalue(pkg_name, comp_variable_name, 'LIB_DIRS', config_suffix)}}> APPEND)
+        {%- endif %}
+    {%endfor %}
+    ########## AGGREGATED GLOBAL TARGET WITH THE COMPONENTS #####################
+    {%- for comp_variable_name, comp_target_name in components_names %}
+    set_property(TARGET {{root_target_name}} PROPERTY INTERFACE_LINK_LIBRARIES {{ comp_target_name }} APPEND)
+    {%- endfor %}
+{%- endif %}
+########## For the modules (FindXXX)
+set({{ pkg_name }}_LIBRARIES{{ config_suffix }} {{root_target_name}})
diff --git a/pkgs/development/tools/build-managers/conan/cmakedeps/cmaketargets.jinja b/pkgs/development/tools/build-managers/conan/cmakedeps/cmaketargets.jinja
new file mode 100644
index 000000000000..30784e69d4db
--- /dev/null
+++ b/pkgs/development/tools/build-managers/conan/cmakedeps/cmaketargets.jinja
@@ -0,0 +1,42 @@
+# Load the debug and release variables
+get_filename_component(_DIR "${CMAKE_CURRENT_LIST_FILE}" PATH)
+file(GLOB DATA_FILES "{{data_pattern}}")
+foreach(f ${DATA_FILES})
+    include(${f})
+endforeach()
+# Create the targets for all the components
+foreach(_COMPONENT {{ '${' + pkg_name + '_COMPONENT_NAMES' + '}' }} )
+    if(NOT TARGET ${_COMPONENT})
+        add_library(${_COMPONENT} INTERFACE IMPORTED)
+        message(STATUS "Conan: Component target declared '${_COMPONENT}'")
+    endif()
+endforeach()
+if(NOT TARGET {{ root_target_name }})
+    add_library({{ root_target_name }} INTERFACE IMPORTED)
+    message(STATUS "Conan: Target declared '{{ root_target_name }}'")
+endif()
+{%- for alias, target in cmake_target_aliases.items() %}
+if(NOT TARGET {{alias}})
+    add_library({{alias}} INTERFACE IMPORTED)
+    set_property(TARGET {{ alias }} PROPERTY INTERFACE_LINK_LIBRARIES {{target}})
+    message(STATUS "Conan: Target declared '{{ alias }}'")
+else()
+    message(WARNING "Target name '{{alias}}' already exists.")
+endif()
+{%- endfor %}
+{%- for comp_name, component_aliases in cmake_component_target_aliases.items() %}
+    {%- for alias, target in component_aliases.items() %}
+if(NOT TARGET {{alias}})
+    add_library({{alias}} INTERFACE IMPORTED)
+    set_property(TARGET {{ alias }} PROPERTY INTERFACE_LINK_LIBRARIES {{target}})
+else()
+    message(WARNING "Target name '{{alias}}' already exists.")
+endif()
+    {%- endfor %}
+{%- endfor %}
+# Load the debug and release library finders
+get_filename_component(_DIR "${CMAKE_CURRENT_LIST_FILE}" PATH)
+file(GLOB CONFIG_FILES "${_DIR}/{{ target_pattern }}")
+foreach(f ${CONFIG_FILES})
+    include(${f})
+endforeach()
diff --git a/pkgs/development/tools/build-managers/conan/cmakedeps/cmaketargetsdata.jinja b/pkgs/development/tools/build-managers/conan/cmakedeps/cmaketargetsdata.jinja
new file mode 100644
index 000000000000..0ef91ab06199
--- /dev/null
+++ b/pkgs/development/tools/build-managers/conan/cmakedeps/cmaketargetsdata.jinja
@@ -0,0 +1,64 @@
+message(STATUS "Conan: {{ pkg_name }} Including data for ${global_cpp.include_paths}'")
+########### AGGREGATED COMPONENTS AND DEPENDENCIES FOR THE MULTI CONFIG #####################
+#############################################################################################
+{% if components_names %}
+list(APPEND {{ pkg_name }}_COMPONENT_NAMES {{ components_names }})
+list(REMOVE_DUPLICATES {{ pkg_name }}_COMPONENT_NAMES)
+{% else %}
+set({{ pkg_name }}_COMPONENT_NAMES "")
+{% endif %}
+{% if dependency_filenames %}
+list(APPEND {{ pkg_name }}_FIND_DEPENDENCY_NAMES {{ dependency_filenames }})
+list(REMOVE_DUPLICATES {{ pkg_name }}_FIND_DEPENDENCY_NAMES)
+{% else %}
+set({{ pkg_name }}_FIND_DEPENDENCY_NAMES "")
+{% endif %}
+{% for dep_name, mode in dependency_find_modes.items() %}
+set({{ dep_name }}_FIND_MODE "{{ mode }}")
+{% endfor %}
+########### VARIABLES #######################################################################
+#############################################################################################
+set({{ pkg_name }}_PACKAGE_FOLDER{{ config_suffix }} "{{ package_folder }}")
+set({{ pkg_name }}_BUILD_MODULES_PATHS{{ config_suffix }} {{ global_cpp.build_modules_paths }})
+{% if not has_components %}
+set({{ pkg_name }}_INCLUDE_DIRS{{ config_suffix }} {{ global_cpp.include_paths }})
+set({{ pkg_name }}_RES_DIRS{{ config_suffix }} {{ global_cpp.res_paths }})
+set({{ pkg_name }}_DEFINITIONS{{ config_suffix }} {{ global_cpp.defines }})
+set({{ pkg_name }}_SHARED_LINK_FLAGS{{ config_suffix }} {{ global_cpp.sharedlinkflags_list }})
+set({{ pkg_name }}_EXE_LINK_FLAGS{{ config_suffix }} {{ global_cpp.exelinkflags_list }})
+set({{ pkg_name }}_OBJECTS{{ config_suffix }} {{ global_cpp.objects_list }})
+set({{ pkg_name }}_COMPILE_DEFINITIONS{{ config_suffix }} {{ global_cpp.compile_definitions }})
+set({{ pkg_name }}_COMPILE_OPTIONS_C{{ config_suffix }} {{ global_cpp.cflags_list }})
+set({{ pkg_name }}_COMPILE_OPTIONS_CXX{{ config_suffix }} {{ global_cpp.cxxflags_list}})
+set({{ pkg_name }}_LIB_DIRS{{ config_suffix }} {{ global_cpp.lib_paths }})
+set({{ pkg_name }}_LIBS{{ config_suffix }} {{ global_cpp.libs }})
+set({{ pkg_name }}_SYSTEM_LIBS{{ config_suffix }} {{ global_cpp.system_libs }})
+set({{ pkg_name }}_FRAMEWORK_DIRS{{ config_suffix }} {{ global_cpp.framework_paths }})
+set({{ pkg_name }}_FRAMEWORKS{{ config_suffix }} {{ global_cpp.frameworks }})
+set({{ pkg_name }}_BUILD_DIRS{{ config_suffix }} {{ global_cpp.build_paths }})
+{% else %}
+set({{ pkg_name }}_COMPONENTS{{ config_suffix }} {{ components_names }})
+{%- for comp_variable_name, comp_target_name, cpp in components_cpp %}
+########### COMPONENT {{ comp_target_name }} VARIABLES ############################################
+set({{ pkg_name }}_{{ comp_variable_name }}_INCLUDE_DIRS{{ config_suffix }} {{ cpp.include_paths }})
+set({{ pkg_name }}_{{ comp_variable_name }}_LIB_DIRS{{ config_suffix }} {{ cpp.lib_paths }})
+set({{ pkg_name }}_{{ comp_variable_name }}_RES_DIRS{{ config_suffix }} {{ cpp.res_paths }})
+set({{ pkg_name }}_{{ comp_variable_name }}_DEFINITIONS{{ config_suffix }} {{ cpp.defines }})
+set({{ pkg_name }}_{{ comp_variable_name }}_OBJECTS{{ config_suffix }} {{ cpp.objects_list }})
+set({{ pkg_name }}_{{ comp_variable_name }}_COMPILE_DEFINITIONS{{ config_suffix }} {{ cpp.compile_definitions }})
+set({{ pkg_name }}_{{ comp_variable_name }}_COMPILE_OPTIONS_C{{ config_suffix }} "{{ cpp.cflags_list }}")
+set({{ pkg_name }}_{{ comp_variable_name }}_COMPILE_OPTIONS_CXX{{ config_suffix }} "{{ cpp.cxxflags_list }}")
+set({{ pkg_name }}_{{ comp_variable_name }}_LIBS{{ config_suffix }} {{ cpp.libs }})
+set({{ pkg_name }}_{{ comp_variable_name }}_SYSTEM_LIBS{{ config_suffix }} {{ cpp.system_libs }})
+set({{ pkg_name }}_{{ comp_variable_name }}_FRAMEWORK_DIRS{{ config_suffix }} {{ cpp.framework_paths }})
+set({{ pkg_name }}_{{ comp_variable_name }}_FRAMEWORKS{{ config_suffix }} {{ cpp.frameworks }})
+set({{ pkg_name }}_{{ comp_variable_name }}_DEPENDENCIES{{ config_suffix }} {{ cpp.public_deps }})
+set({{ pkg_name }}_{{ comp_variable_name }}_SHARED_LINK_FLAGS{{ config_suffix }} {{ cpp.sharedlinkflags_list }})
+set({{ pkg_name }}_{{ comp_variable_name }}_EXE_LINK_FLAGS{{ config_suffix }} {{ cpp.exelinkflags_list }})
+set({{ pkg_name }}_{{ comp_variable_name }}_LINKER_FLAGS{{ config_suffix }}
+        $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>{{ ':${' }}{{ pkg_name }}_{{ comp_variable_name }}_SHARED_LINK_FLAGS{{ config_suffix }}}>
+        $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>{{ ':${' }}{{ pkg_name }}_{{ comp_variable_name }}_SHARED_LINK_FLAGS{{ config_suffix }}}>
+        $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>{{ ':${' }}{{ pkg_name }}_{{ comp_variable_name }}_EXE_LINK_FLAGS{{ config_suffix }}}>
+)
+{%- endfor %}
+{%- endif %}
diff --git a/pkgs/development/tools/build-managers/conan/cmakedeps/cmakeversion.jinja b/pkgs/development/tools/build-managers/conan/cmakedeps/cmakeversion.jinja
new file mode 100644
index 000000000000..1b12e89c42aa
--- /dev/null
+++ b/pkgs/development/tools/build-managers/conan/cmakedeps/cmakeversion.jinja
@@ -0,0 +1,20 @@
+set(PACKAGE_VERSION "{{ version }}")
+if(PACKAGE_VERSION VERSION_LESS PACKAGE_FIND_VERSION)
+    set(PACKAGE_VERSION_COMPATIBLE FALSE)
+else()
+
+    if("{{ version }}" MATCHES "^([0-9]+)\\\\.")
+        set(CVF_VERSION_MAJOR {{ '${CMAKE_MATCH_1}' }})
+    else()
+        set(CVF_VERSION_MAJOR "{{ version }}")
+    endif()
+    if(PACKAGE_FIND_VERSION_MAJOR STREQUAL CVF_VERSION_MAJOR)
+        set(PACKAGE_VERSION_COMPATIBLE TRUE)
+    else()
+        set(PACKAGE_VERSION_COMPATIBLE FALSE)
+    endif()
+    if(PACKAGE_FIND_VERSION STREQUAL PACKAGE_VERSION)
+        set(PACKAGE_VERSION_EXACT TRUE)
+    endif()
+    set(PACKAGE_VERSION_COMPATIBLE TRUE)
+endif()
diff --git a/pkgs/development/tools/build-managers/conan/cmakedeps/default.nix b/pkgs/development/tools/build-managers/conan/cmakedeps/default.nix
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/development/tools/build-managers/conan/cmakedeps/j2clicustom.py b/pkgs/development/tools/build-managers/conan/cmakedeps/j2clicustom.py
new file mode 100644
index 000000000000..a69fa269362f
--- /dev/null
+++ b/pkgs/development/tools/build-managers/conan/cmakedeps/j2clicustom.py
@@ -0,0 +1,39 @@
+def j2_environment(env):
+    """ Modify the context and return it """
+    # An extra variable'
+    import os
+    pkg = os.environ['pkg_name']
+    target_aliases={}
+    alias_parts_env = os.environ.get('cmake_aliases', '')
+    if alias_parts_env:
+        target_aliases={v: f'{pkg}::{pkg}' for v in alias_parts_env.split(',')}
+
+    include_paths = [
+        f"{os.environ['out']}/include"
+    ]
+    extra_includes = os.environ.get('extra_includes')
+    if extra_includes:
+        include_paths += [os.environ['out'] + '/' + inc for inc in extra_includes.split(" ")]
+
+    global_cpp={
+        "build_modules_paths": "",
+        "include_paths": " ".join(include_paths),
+        "res_paths": "",
+        "defines": "",
+        "sharedlinkflags_list": "",
+        "exelinkflags_list": "",
+        "objects_list": "",
+        "compile_definitions": "",
+        "cflags_list": "",
+        "cxxflags_list": "",
+        "lib_paths": f"{os.environ['out']}/lib",
+        "libs": os.environ.get('conan_lib_search', ''),
+        "system_libs": "",
+        "framework_paths": "",
+        "frameworks": "",
+        "build_paths": "",
+    }
+    env.globals.update(cmake_target_aliases=target_aliases,cmake_component_target_aliases={}, deps_targets_names="",
+    components_names=None, set_interface_link_directories=True,
+    dependency_filenames=[], dependency_find_modes={},global_cpp=global_cpp)
+    return env
diff --git a/pkgs/development/tools/build-managers/conan/default.nix b/pkgs/development/tools/build-managers/conan/default.nix
index a72106ace3c4..005093a842dc 100644
--- a/pkgs/development/tools/build-managers/conan/default.nix
+++ b/pkgs/development/tools/build-managers/conan/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, python3, fetchFromGitHub, git, pkg-config }:
+{ lib, stdenv, python3, fetchFromGitHub, git, pkg-config, j2cli, symlinkJoin }:
 
 # Note:
 # Conan has specific dependency demands; check
@@ -87,6 +87,8 @@ in newPython.pkgs.buildPythonApplication rec {
     homepage = "https://conan.io";
     description = "Decentralized and portable C/C++ package manager";
     license = licenses.mit;
-    maintainers = with maintainers; [ HaoZeke ];
+    maintainers = with maintainers; [ HaoZeke LunNova ];
   };
+
+  passthru.withConanCMakeDepsFile = import ./withConanCMakeDepsFile.nix { inherit stdenv lib symlinkJoin j2cli; };
 }
diff --git a/pkgs/development/tools/build-managers/conan/hooks/default.nix b/pkgs/development/tools/build-managers/conan/hooks/default.nix
new file mode 100644
index 000000000000..f47560921af3
--- /dev/null
+++ b/pkgs/development/tools/build-managers/conan/hooks/default.nix
@@ -0,0 +1,13 @@
+# Hooks for building Octave packages.
+{ octave
+, lib
+, callPackage
+, makeSetupHook
+}:
+
+rec {
+  writeRequiredOctavePackagesHook = callPackage ({ }:
+    makeSetupHook {
+      name = "write-required-octave-packages-hook";
+    } ./write-required-octave-packages-hook.sh) {};
+}
diff --git a/pkgs/development/tools/build-managers/conan/hooks/octave-write-required-octave-packages-hook.sh b/pkgs/development/tools/build-managers/conan/hooks/octave-write-required-octave-packages-hook.sh
new file mode 100644
index 000000000000..c5f41005dbe7
--- /dev/null
+++ b/pkgs/development/tools/build-managers/conan/hooks/octave-write-required-octave-packages-hook.sh
@@ -0,0 +1,6 @@
+#TODO: Make a hook which does equivalent to https://docs.conan.io/en/latest/reference/conanfile/tools/cmake/cmakedeps.html
+# https://github.com/conan-io/conan/blob/develop/conan/tools/cmake/cmakedeps/templates/config.py
+# so can use as a dep in conan projects
+
+
+https://blog.karatos.in/a?ID=01000-1cfb4754-689d-453a-8ac6-3b711d59186b - use cmake right
diff --git a/pkgs/development/tools/build-managers/conan/withConanCMakeDepsFile.nix b/pkgs/development/tools/build-managers/conan/withConanCMakeDepsFile.nix
new file mode 100644
index 000000000000..4c7efc7e4886
--- /dev/null
+++ b/pkgs/development/tools/build-managers/conan/withConanCMakeDepsFile.nix
@@ -0,0 +1,94 @@
+{ stdenv, lib, symlinkJoin, j2cli }:
+{ package, pkg_name ? null, file_name ? null, version ? null, aliases ? [ ], lib_search ? "", extra_includes ? "" }:
+symlinkJoin {
+  name = package.name;
+  paths = [ package ];
+  postBuild =
+    let
+      _pkg_name = if pkg_name != null then pkg_name else package.pname;
+      _file_name = if file_name != null then file_name else _pkg_name;
+      _version = if version != null then version else package.version;
+      pkg_name_lower = lib.strings.toLower _pkg_name;
+      root_target = "${pkg_name_lower}::${pkg_name_lower}";
+    in
+    ''
+      if [ -d $out/lib/cmake ]; then
+        #ls -al --color=auto $out $out/lib $out/lib/cmake
+        rm -rf $out/lib/cmake
+        # cp -r --reflink=auto ${package}/lib/ $out/lib/
+      fi
+
+      if true || [ ! -f $out/lib/cmake/${_pkg_name}/${_file_name}Config.cmake ]; then
+
+      export extra_includes="${extra_includes}"
+
+      mkdir -p $out/lib/cmake/${_pkg_name}/
+      file_name=${_file_name} \
+      pkg_name=${_pkg_name} \
+      targets_include_file=${_file_name}Targets.cmake \
+      version=${_version} \
+      config_suffix= \
+      check_components_exist=true \
+      is_module=false \
+      ${j2cli}/bin/j2 ${./cmakedeps/cmake.jinja} -o $out/lib/cmake/${_pkg_name}/${_file_name}Config.cmake
+      file_name=${_file_name} \
+      pkg_name=${_pkg_name} \
+      targets_include_file=${_file_name}Targets.cmake \
+      version=${_version} \
+      config_suffix= \
+      check_components_exist=true \
+      is_module=false \
+      ${j2cli}/bin/j2 ${./cmakedeps/cmakeversion.jinja} -o $out/lib/cmake/${_pkg_name}/${_file_name}ConfigVersion.cmake
+
+
+      file_name=${_file_name} \
+      pkg_name=${_pkg_name} \
+      targets_include_file=${_file_name}Targets.cmake \
+      version=${_version} \
+      data_pattern='$'{_DIR}/${_file_name}-*-data.cmake \
+      target_pattern=${_file_name}-Target-*.cmake \
+      root_target_name=${root_target}  \
+      config_suffix= \
+      check_components_exist=true \
+      is_module=false \
+      cmake_aliases=${builtins.concatStringsSep "," aliases} \
+      ${j2cli}/bin/j2 ${./cmakedeps/cmaketargets.jinja} --customize ${./cmakedeps/j2clicustom.py} -o $out/lib/cmake/${_pkg_name}/${_file_name}Targets.cmake
+
+
+      file_name=${_file_name} \
+      pkg_name=${_pkg_name} \
+      targets_include_file=${_file_name}Targets.cmake \
+      version=${_version} \
+      target_pattern=${_file_name}-Target-*.cmake \
+      root_target_name=${root_target}  \
+      config=RELEASE \
+      configuration=Release \
+      config_suffix= \
+      check_components_exist=true \
+      is_module=false \
+      cmake_aliases=${builtins.concatStringsSep "," aliases} \
+      ${j2cli}/bin/j2 ${./cmakedeps/cmakerelease.jinja} --customize ${./cmakedeps/j2clicustom.py} -o $out/lib/cmake/${_pkg_name}/${_file_name}-Target-release.cmake
+
+      file_name=${_file_name} \
+      pkg_name=${_pkg_name} \
+      targets_include_file=${_file_name}Targets.cmake \
+      version=${_version} \
+      target_pattern=${_file_name}-Target-*.cmake \
+      root_target_name=${root_target}  \
+      config=RELEASE \
+      configuration=Release \
+      config_suffix= \
+      check_components_exist=true \
+      is_module=false \
+      package_folder=${package} \
+      has_components= \
+      conan_lib_search="${lib_search}" \
+      cmake_aliases=${builtins.concatStringsSep "," aliases} \
+      ${j2cli}/bin/j2 ${./cmakedeps/cmaketargetsdata.jinja} --customize ${./cmakedeps/j2clicustom.py} -o $out/lib/cmake/${_pkg_name}/${_file_name}-release-${stdenv.system}-data.cmake
+
+      echo $out/lib/cmake/${_pkg_name}/${_file_name}Targets.cmake
+      cat $out/lib/cmake/${_pkg_name}/${_file_name}Targets.cmake
+
+      fi
+    '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 342fd5b42ee8..b6e22c75c0dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31552,9 +31552,9 @@ with pkgs;
 
   curaengine_stable = callPackage ../applications/misc/curaengine/stable.nix { };
 
-  curaengine = callPackage ../applications/misc/curaengine { inherit (python3.pkgs) libarcus; };
+  curaengine = callPackage ../applications/misc/curaengine { inherit (python3.pkgs) libarcus; protobuf = protobuf3_21; };
 
-  cura = libsForQt5.callPackage ../applications/misc/cura { };
+  cura = qt6Packages.callPackage ../applications/misc/cura { };
 
   curaPlugins = callPackage ../applications/misc/cura/plugins.nix { };
 
