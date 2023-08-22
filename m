From: "Tom Westerhout" <14264576+twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] arrayfire: avoid FetchContent downloading stuff
Date: Tue, 22 Aug 2023 12:06:07 +0000
Message-ID: <250753.patch.12eb3a5731af@nixpkgs.nixlore.dev>
In-Reply-To: <250753@nixpkgs.nixlore.dev>
References: <250753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250753/commits/12eb3a5731afb0b139a8bd82d3b6d7482a09ec80
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/arrayfire/default.nix           |  8 +----
 .../libraries/arrayfire/no-assets.patch       | 30 +++++++-----------
 .../libraries/arrayfire/no-download.patch     | 31 +++++++++++++++++++
 pkgs/development/libraries/forge/default.nix  | 19 +++++-------
 .../libraries/forge/no-download-glad.patch    | 31 +++++++++++++++++++
 5 files changed, 82 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/development/libraries/arrayfire/no-download.patch
 create mode 100644 pkgs/development/libraries/forge/no-download-glad.patch

diff --git a/pkgs/development/libraries/arrayfire/default.nix b/pkgs/development/libraries/arrayfire/default.nix
index eeafd10b9fafd..5c4336572b8f4 100644
--- a/pkgs/development/libraries/arrayfire/default.nix
+++ b/pkgs/development/libraries/arrayfire/default.nix
@@ -10,7 +10,6 @@
 , fmt_9
 , forge
 , freeimage
-, git
 , gtest
 , lapack
 , lib
@@ -131,7 +130,7 @@ stdenv.mkDerivation rec {
 
   # ArrayFire have a repo with assets for the examples. Since we don't build
   # the examples anyway, remove the dependency on assets.
-  patches = [ ./no-assets.patch ];
+  patches = [ ./no-assets.patch ./no-download.patch ];
 
   postPatch = ''
     mkdir -p ./extern/af_glad-src
@@ -209,11 +208,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    # ArrayFire have their own CMake functions for downloading the
-    # dependencies, and it uses git. Even though we bypass that system by
-    # downloading the dependencies beforehand, CMake files still invoke git for
-    # checking...
-    git
     pkg-config
     python3
   ];
diff --git a/pkgs/development/libraries/arrayfire/no-assets.patch b/pkgs/development/libraries/arrayfire/no-assets.patch
index fdcf7083b0dc3..b8820f8aa55bd 100644
--- a/pkgs/development/libraries/arrayfire/no-assets.patch
+++ b/pkgs/development/libraries/arrayfire/no-assets.patch
@@ -1,8 +1,8 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index deafa7a75..b9ca54621 100644
+index 12d6e557c..cc004555d 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -320,11 +320,11 @@ if(NOT TARGET nonstd::span-lite)
+@@ -321,11 +321,6 @@ if(NOT TARGET nonstd::span-lite)
  
  endif()
  
@@ -11,31 +11,25 @@ index deafa7a75..b9ca54621 100644
 -  REF master
 -)
 -set(ASSETS_DIR ${${assets_prefix}_SOURCE_DIR})
-+# af_dep_check_and_populate(${assets_prefix}
-+#   URI https://github.com/arrayfire/assets.git
-+#   REF master
-+# )
-+# set(ASSETS_DIR ${${assets_prefix}_SOURCE_DIR})
  
  # when crosscompiling use the bin2cpp file from the native bin directory
  if(CMAKE_CROSSCOMPILING)
-@@ -477,13 +477,13 @@ install(FILES ${ArrayFire_BINARY_DIR}/include/af/version.h
- # source files does not depend on AF_BUILD_EXAMPLES
- # when AF_BUILD_EXAMPLES is OFF, the examples source is installed without
- # building the example executables
+@@ -473,18 +468,6 @@ install(FILES ${ArrayFire_BINARY_DIR}/include/af/version.h
+         DESTINATION "${AF_INSTALL_INC_DIR}/af/"
+         COMPONENT headers)
+ 
+-# install the examples irrespective of the AF_BUILD_EXAMPLES value
+-# only the examples source files are installed, so the installation of these
+-# source files does not depend on AF_BUILD_EXAMPLES
+-# when AF_BUILD_EXAMPLES is OFF, the examples source is installed without
+-# building the example executables
 -install(DIRECTORY examples/ #NOTE The slash at the end is important
 -    DESTINATION ${AF_INSTALL_EXAMPLE_DIR}
 -    COMPONENT examples)
-+# install(DIRECTORY examples/ #NOTE The slash at the end is important
-+#     DESTINATION ${AF_INSTALL_EXAMPLE_DIR}
-+#     COMPONENT examples)
- 
+-
 -install(DIRECTORY ${ASSETS_DIR}/examples/ #NOTE The slash at the end is important
 -    DESTINATION ${AF_INSTALL_EXAMPLE_DIR}
 -    COMPONENT examples)
-+#install(DIRECTORY ${ASSETS_DIR}/examples/ #NOTE The slash at the end is important
-+#    DESTINATION ${AF_INSTALL_EXAMPLE_DIR}
-+#    COMPONENT examples)
  
  install(DIRECTORY "${ArrayFire_SOURCE_DIR}/LICENSES/"
      DESTINATION LICENSES
diff --git a/pkgs/development/libraries/arrayfire/no-download.patch b/pkgs/development/libraries/arrayfire/no-download.patch
new file mode 100644
index 0000000000000..f7903e74112da
--- /dev/null
+++ b/pkgs/development/libraries/arrayfire/no-download.patch
@@ -0,0 +1,31 @@
+diff --git a/CMakeModules/AFconfigure_deps_vars.cmake b/CMakeModules/AFconfigure_deps_vars.cmake
+index aac332f5a..e9e711159 100644
+--- a/CMakeModules/AFconfigure_deps_vars.cmake
++++ b/CMakeModules/AFconfigure_deps_vars.cmake
+@@ -94,7 +94,7 @@ macro(af_dep_check_and_populate dep_prefix)
+         URL            ${adcp_args_URI}
+         URL_HASH       ${adcp_args_REF}
+         DOWNLOAD_COMMAND \"\"
+-        UPDATE_DISCONNECTED ON
++        UPDATE_COMMAND \"\"
+         SOURCE_DIR     "${ArrayFire_SOURCE_DIR}/extern/${dep_prefix}-src"
+         BINARY_DIR     "${ArrayFire_BINARY_DIR}/extern/${dep_prefix}-build"
+         SUBBUILD_DIR   "${ArrayFire_BINARY_DIR}/extern/${dep_prefix}-subbuild"
+@@ -104,7 +104,7 @@ macro(af_dep_check_and_populate dep_prefix)
+         QUIET
+         URL            ${adcp_args_URI}
+         DOWNLOAD_COMMAND \"\"
+-        UPDATE_DISCONNECTED ON
++        UPDATE_COMMAND \"\"
+         SOURCE_DIR     "${ArrayFire_SOURCE_DIR}/extern/${dep_prefix}-src"
+         BINARY_DIR     "${ArrayFire_BINARY_DIR}/extern/${dep_prefix}-build"
+         SUBBUILD_DIR   "${ArrayFire_BINARY_DIR}/extern/${dep_prefix}-subbuild"
+@@ -116,7 +116,7 @@ macro(af_dep_check_and_populate dep_prefix)
+         GIT_REPOSITORY ${adcp_args_URI}
+         GIT_TAG        ${adcp_args_REF}
+         DOWNLOAD_COMMAND \"\"
+-        UPDATE_DISCONNECTED ON
++        UPDATE_COMMAND \"\"
+         SOURCE_DIR     "${ArrayFire_SOURCE_DIR}/extern/${dep_prefix}-src"
+         BINARY_DIR     "${ArrayFire_BINARY_DIR}/extern/${dep_prefix}-build"
+         SUBBUILD_DIR   "${ArrayFire_BINARY_DIR}/extern/${dep_prefix}-subbuild"
diff --git a/pkgs/development/libraries/forge/default.nix b/pkgs/development/libraries/forge/default.nix
index 6e576545c970e..d9996ada50675 100644
--- a/pkgs/development/libraries/forge/default.nix
+++ b/pkgs/development/libraries/forge/default.nix
@@ -5,7 +5,6 @@
 , fontconfig
 , freeimage
 , freetype
-, git
 , glfw3
 , glm
 , lib
@@ -32,27 +31,23 @@ stdenv.mkDerivation rec {
     owner = "arrayfire";
     repo = "glad";
     rev = "b94680aee5b8ce01ae1644c5f2661769366c765a";
-    sha256 = "sha256-CrZy76gOGMpy9f1NuMK4tokZ57U//zYeNH5ZYY0SC2U=";
+    hash = "sha256-CrZy76gOGMpy9f1NuMK4tokZ57U//zYeNH5ZYY0SC2U=";
   };
 
+  # This patch ensures that Forge does not try to fetch glad from GitHub and
+  # uses our sources that we've checked out via Nix.
+  patches = [ ./no-download-glad.patch ];
+
   postPatch = ''
-    mkdir -p ./extern/fg_glad-src
-    cp -R --no-preserve=mode,ownership ${glad}/* ./extern/fg_glad-src/
+    mkdir -p ./extern
+    cp -R --no-preserve=mode,ownership ${glad} ./extern/fg_glad-src
     ln -s ${opencl-clhpp} ./extern/cl2hpp
-
-    substituteInPlace CMakeModules/ForgeConfigureDepsVars.cmake \
-      --replace 'set(BUILD_OFFLINE OFF)' 'set(BUILD_OFFLINE ON)'
   '';
 
   cmakeFlags = [ "-DFETCHCONTENT_FULLY_DISCONNECTED=ON" ];
 
   nativeBuildInputs = [
     cmake
-    # ArrayFire have their own CMake functions for downloading the
-    # dependencies, and it uses git. Even though we bypass that system by
-    # downloading the dependencies beforehand, CMake files still invoke git for
-    # checking...
-    git
     pkg-config
   ];
 
diff --git a/pkgs/development/libraries/forge/no-download-glad.patch b/pkgs/development/libraries/forge/no-download-glad.patch
new file mode 100644
index 0000000000000..0957be82a3b7d
--- /dev/null
+++ b/pkgs/development/libraries/forge/no-download-glad.patch
@@ -0,0 +1,31 @@
+diff --git a/CMakeModules/ForgeConfigureDepsVars.cmake b/CMakeModules/ForgeConfigureDepsVars.cmake
+index ee5c2fc..2f75181 100644
+--- a/CMakeModules/ForgeConfigureDepsVars.cmake
++++ b/CMakeModules/ForgeConfigureDepsVars.cmake
+@@ -84,7 +84,7 @@ macro(fg_dep_check_and_populate dep_prefix)
+         URL            ${fdcp_args_URI}
+         URL_HASH       ${fdcp_args_REF}
+         DOWNLOAD_COMMAND \"\"
+-        UPDATE_DISCONNECTED ON
++        UPDATE_COMMAND \"\"
+         SOURCE_DIR     "${Forge_SOURCE_DIR}/extern/${dep_prefix}-src"
+         BINARY_DIR     "${Forge_BINARY_DIR}/extern/${dep_prefix}-build"
+         SUBBUILD_DIR   "${Forge_BINARY_DIR}/extern/${dep_prefix}-subbuild"
+@@ -94,7 +94,7 @@ macro(fg_dep_check_and_populate dep_prefix)
+         QUIET
+         URL            ${fdcp_args_URI}
+         DOWNLOAD_COMMAND \"\"
+-        UPDATE_DISCONNECTED ON
++        UPDATE_COMMAND \"\"
+         SOURCE_DIR     "${Forge_SOURCE_DIR}/extern/${dep_prefix}-src"
+         BINARY_DIR     "${Forge_BINARY_DIR}/extern/${dep_prefix}-build"
+         SUBBUILD_DIR   "${Forge_BINARY_DIR}/extern/${dep_prefix}-subbuild"
+@@ -106,7 +106,7 @@ macro(fg_dep_check_and_populate dep_prefix)
+         GIT_REPOSITORY ${fdcp_args_URI}
+         GIT_TAG        ${fdcp_args_REF}
+         DOWNLOAD_COMMAND \"\"
+-        UPDATE_DISCONNECTED ON
++        UPDATE_COMMAND \"\"
+         SOURCE_DIR     "${Forge_SOURCE_DIR}/extern/${dep_prefix}-src"
+         BINARY_DIR     "${Forge_BINARY_DIR}/extern/${dep_prefix}-build"
+         SUBBUILD_DIR   "${Forge_BINARY_DIR}/extern/${dep_prefix}-subbuild"
