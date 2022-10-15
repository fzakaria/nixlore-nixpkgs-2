From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] addHardwareRunpath: init, alias addOpenGLRunpath
Date: Sat, 15 Oct 2022 18:35:49 +0000
Message-ID: <196174.patch.d2232657a502@nixpkgs.nixlore.dev>
In-Reply-To: <196174@nixpkgs.nixlore.dev>
References: <196174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196174/commits/d2232657a502b511de7adc793d14922d005136f8
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/xserver.nix             |  2 +-
 pkgs/applications/graphics/renderdoc/default.nix   |  6 +++---
 pkgs/applications/misc/blender/default.nix         |  6 +++---
 pkgs/applications/misc/firestarter/default.nix     |  6 +++---
 pkgs/applications/misc/gpu-burn/default.nix        |  6 +++---
 .../networking/browsers/brave/default.nix          |  4 ++--
 .../networking/browsers/google-chrome/default.nix  |  4 ++--
 .../instant-messengers/feishu/default.nix          |  4 ++--
 pkgs/applications/science/math/cntk/default.nix    |  6 +++---
 .../science/math/mathematica/generic.nix           | 10 +++++-----
 .../applications/video/davinci-resolve/default.nix |  8 ++++----
 pkgs/applications/video/mpv/default.nix            |  8 ++++----
 pkgs/applications/video/obs-studio/default.nix     |  8 ++++----
 .../virtualization/libnvidia-container/default.nix |  4 ++--
 .../build-support/add-opengl-runpath/setup-hook.sh |  4 ++--
 .../cudatoolkit/auto-add-opengl-runpath-hook.sh    |  2 +-
 pkgs/development/compilers/cudatoolkit/common.nix  | 14 +++++++-------
 .../compilers/cudatoolkit/redist/overrides.nix     |  4 ++--
 pkgs/development/libraries/ffmpeg-full/default.nix | 10 +++++-----
 pkgs/development/libraries/ffmpeg/generic.nix      | 10 +++++-----
 .../libraries/gstreamer/bad/default.nix            |  4 ++--
 pkgs/development/libraries/libglvnd/default.nix    | 10 +++++-----
 .../libraries/nvidia-vaapi-driver/default.nix      |  6 +++---
 pkgs/development/libraries/ocl-icd/default.nix     |  2 +-
 pkgs/development/libraries/openvino/default.nix    |  6 +++---
 .../libraries/rocm-opencl-runtime/default.nix      |  4 ++--
 .../development/libraries/rocm-runtime/default.nix |  2 +-
 .../libraries/science/math/cudnn/generic.nix       |  2 +-
 .../libraries/science/math/cutensor/generic.nix    |  8 ++++----
 .../libraries/science/math/faiss/default.nix       | 10 +++++-----
 .../libraries/science/math/libtorch/bin.nix        |  6 +++---
 .../libraries/science/math/nccl/default.nix        |  8 ++++----
 .../libraries/vulkan-loader/default.nix            |  4 ++--
 pkgs/development/libraries/webkitgtk/default.nix   |  4 ++--
 pkgs/development/python-modules/cupy/default.nix   |  6 +++---
 pkgs/development/python-modules/jaxlib/bin.nix     |  6 +++---
 pkgs/development/python-modules/jaxlib/default.nix |  6 +++---
 .../python-modules/libgpuarray/default.nix         |  6 +++---
 pkgs/development/python-modules/numba/default.nix  |  6 +++---
 pkgs/development/python-modules/pycuda/default.nix |  6 +++---
 pkgs/development/python-modules/tensorflow/bin.nix |  6 +++---
 .../python-modules/tensorflow/default.nix          | 10 +++++-----
 pkgs/development/python-modules/torch/bin.nix      |  6 +++---
 pkgs/development/tools/hover/default.nix           |  6 +++---
 pkgs/servers/hqplayerd/default.nix                 |  8 ++++----
 pkgs/test/cuda/cuda-library-samples/generic.nix    |  6 +++---
 pkgs/test/cuda/cuda-samples/generic.nix            |  6 +++---
 pkgs/tools/graphics/mangohud/default.nix           |  6 +++---
 pkgs/tools/system/nvtop/default.nix                |  6 +++---
 pkgs/top-level/aliases.nix                         |  1 +
 pkgs/top-level/all-packages.nix                    |  2 +-
 pkgs/top-level/cuda-packages.nix                   |  4 ++--
 52 files changed, 153 insertions(+), 152 deletions(-)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 83a71dcf23e0..5d0bb02fe5e4 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -699,7 +699,7 @@ in
 
         environment =
           optionalAttrs config.hardware.opengl.setLdLibraryPath
-            { LD_LIBRARY_PATH = lib.makeLibraryPath [ pkgs.addOpenGLRunpath.driverLink ]; }
+            { LD_LIBRARY_PATH = lib.makeLibraryPath [ pkgs.addHardwareRunpath.driverLink ]; }
           // cfg.displayManager.job.environment;
 
         preStart =
diff --git a/pkgs/applications/graphics/renderdoc/default.nix b/pkgs/applications/graphics/renderdoc/default.nix
index aa452f8de2c7..386cbdf2307c 100644
--- a/pkgs/applications/graphics/renderdoc/default.nix
+++ b/pkgs/applications/graphics/renderdoc/default.nix
@@ -17,7 +17,7 @@
 , pcre
 , automake
 , autoconf
-, addOpenGLRunpath
+, addHardwareRunpath
 , waylandSupport ? false
 , wayland
 }:
@@ -47,7 +47,7 @@ mkDerivation rec {
   # TODO: figure out how to make cmake recognise pyside2
   ++ lib.optional waylandSupport wayland;
 
-  nativeBuildInputs = [ cmake makeWrapper pkg-config bison pcre automake autoconf addOpenGLRunpath ];
+  nativeBuildInputs = [ cmake makeWrapper pkg-config bison pcre automake autoconf addHardwareRunpath ];
 
   postUnpack = ''
     cp -r ${custom_swig} swig
@@ -78,7 +78,7 @@ mkDerivation rec {
 
   # The only documentation for this so far is in pkgs/build-support/add-opengl-runpath/setup-hook.sh
   postFixup = ''
-    addOpenGLRunpath $out/lib/librenderdoc.so
+    addHardwareRunpath $out/lib/librenderdoc.so
   '';
 
   passthru.updateScript = nix-update-script {
diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index e6bdd340c979..f8d8a19421d2 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -3,7 +3,7 @@
 , libjpeg, libpng, libsamplerate, libsndfile
 , libtiff, libGLU, libGL, openal, opencolorio, openexr, openimagedenoise, openimageio2, openjpeg, python310Packages
 , openvdb, libXxf86vm, tbb, alembic
-, zlib, zstd, fftw, opensubdiv, freetype, jemalloc, ocl-icd, addOpenGLRunpath
+, zlib, zstd, fftw, opensubdiv, freetype, jemalloc, ocl-icd, addHardwareRunpath
 , jackaudioSupport ? false, libjack2
 , cudaSupport ? config.cudaSupport or false, cudaPackages ? {}
 , hipSupport ? false, hip # comes with a significantly larger closure size
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
   patches = lib.optional stdenv.isDarwin ./darwin.patch;
 
   nativeBuildInputs = [ cmake makeWrapper python310Packages.wrapPython llvmPackages.llvm.dev ]
-    ++ optionals cudaSupport [ addOpenGLRunpath ];
+    ++ optionals cudaSupport [ addHardwareRunpath ];
   buildInputs =
     [ boost ffmpeg gettext glew ilmbase
       freetype libjpeg libpng libsamplerate libsndfile libtiff
@@ -157,7 +157,7 @@ stdenv.mkDerivation rec {
   postFixup = optionalString cudaSupport ''
     for program in $out/bin/blender $out/bin/.blender-wrapped; do
       isELF "$program" || continue
-      addOpenGLRunpath "$program"
+      addHardwareRunpath "$program"
     done
   '';
 
diff --git a/pkgs/applications/misc/firestarter/default.nix b/pkgs/applications/misc/firestarter/default.nix
index 4e8e4ff61306..3de3d1519cb7 100644
--- a/pkgs/applications/misc/firestarter/default.nix
+++ b/pkgs/applications/misc/firestarter/default.nix
@@ -2,7 +2,7 @@
 , lib
 , fetchFromGitHub
 , fetchzip
-, addOpenGLRunpath
+, addHardwareRunpath
 , cmake
 , glibc_multi
 , glibc
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
     git
     pkg-config
   ] ++ lib.optionals withCuda [
-    addOpenGLRunpath
+    addHardwareRunpath
   ];
 
   buildInputs = [ hwloc ] ++ (if withCuda then
@@ -95,7 +95,7 @@ stdenv.mkDerivation rec {
   '';
 
   postFixup = lib.optionalString withCuda ''
-    addOpenGLRunpath $out/bin/FIRESTARTER_CUDA
+    addHardwareRunpath $out/bin/FIRESTARTER_CUDA
   '';
 
   meta = with lib; {
diff --git a/pkgs/applications/misc/gpu-burn/default.nix b/pkgs/applications/misc/gpu-burn/default.nix
index ad11b734762e..8df81a1f4967 100644
--- a/pkgs/applications/misc/gpu-burn/default.nix
+++ b/pkgs/applications/misc/gpu-burn/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, addOpenGLRunpath, cudatoolkit }:
+{ lib, stdenv, fetchFromGitHub, addHardwareRunpath, cudatoolkit }:
 
 stdenv.mkDerivation rec {
   pname = "gpu-burn";
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ cudatoolkit ];
 
-  nativeBuildInputs = [ addOpenGLRunpath ];
+  nativeBuildInputs = [ addHardwareRunpath ];
 
   makeFlags = [ "CUDAPATH=${cudatoolkit}" ];
 
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   '';
 
   postFixup = ''
-    addOpenGLRunpath $out/bin/gpu_burn
+    addHardwareRunpath $out/bin/gpu_burn
   '';
 
   meta = with lib; {
diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
index e9c5cf66d9de..a4bd9a7eddce 100644
--- a/pkgs/applications/networking/browsers/brave/default.nix
+++ b/pkgs/applications/networking/browsers/brave/default.nix
@@ -59,7 +59,7 @@
 
 # For Vulkan support (--enable-features=Vulkan); disabled by default as it seems to break VA-API
 , vulkanSupport ? false
-, addOpenGLRunpath
+, addHardwareRunpath
 , enableVulkan ? vulkanSupport
 }:
 
@@ -179,7 +179,7 @@ stdenv.mkDerivation rec {
       ''}
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
       ${optionalString vulkanSupport ''
-      --prefix XDG_DATA_DIRS  : "${addOpenGLRunpath.driverLink}/share"
+      --prefix XDG_DATA_DIRS  : "${addHardwareRunpath.driverLink}/share"
       --add-flags ${escapeShellArg commandLineArgs}
       ''}
     )
diff --git a/pkgs/applications/networking/browsers/google-chrome/default.nix b/pkgs/applications/networking/browsers/google-chrome/default.nix
index 82d6107d119e..3c83dfb6f95f 100644
--- a/pkgs/applications/networking/browsers/google-chrome/default.nix
+++ b/pkgs/applications/networking/browsers/google-chrome/default.nix
@@ -44,7 +44,7 @@
 , libvaSupport ? true, libva
 
 # For Vulkan support (--enable-features=Vulkan)
-, addOpenGLRunpath
+, addHardwareRunpath
 }:
 
 with lib;
@@ -146,7 +146,7 @@ in stdenv.mkDerivation {
       --prefix LD_LIBRARY_PATH : "$rpath" \
       --prefix PATH            : "$binpath" \
       --suffix PATH            : "${lib.makeBinPath [ xdg-utils ]}" \
-      --prefix XDG_DATA_DIRS   : "$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH:${addOpenGLRunpath.driverLink}/share" \
+      --prefix XDG_DATA_DIRS   : "$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH:${addHardwareRunpath.driverLink}/share" \
       --set CHROME_WRAPPER  "google-chrome-$dist" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
       --add-flags ${escapeShellArg commandLineArgs}
diff --git a/pkgs/applications/networking/instant-messengers/feishu/default.nix b/pkgs/applications/networking/instant-messengers/feishu/default.nix
index a13f161d4194..f564d6d853a4 100644
--- a/pkgs/applications/networking/instant-messengers/feishu/default.nix
+++ b/pkgs/applications/networking/instant-messengers/feishu/default.nix
@@ -1,4 +1,4 @@
-{ addOpenGLRunpath
+{ addHardwareRunpath
 , alsa-lib
 , at-spi2-atk
 , at-spi2-core
@@ -159,7 +159,7 @@ stdenv.mkDerivation rec {
     for executable in $out/opt/bytedance/feishu/{feishu,vulcan/vulcan}; do
       wrapProgram $executable \
         --prefix XDG_DATA_DIRS    :  "$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH" \
-        --prefix LD_LIBRARY_PATH  :  ${rpath}:$out/opt/bytedance/feishu:${addOpenGLRunpath.driverLink}/share \
+        --prefix LD_LIBRARY_PATH  :  ${rpath}:$out/opt/bytedance/feishu:${addHardwareRunpath.driverLink}/share \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
         ${lib.optionalString (commandLineArgs!="") "--add-flags ${lib.escapeShellArg commandLineArgs}"}
     done
diff --git a/pkgs/applications/science/math/cntk/default.nix b/pkgs/applications/science/math/cntk/default.nix
index bffd208f9ef6..d366d4937eb4 100644
--- a/pkgs/applications/science/math/cntk/default.nix
+++ b/pkgs/applications/science/math/cntk/default.nix
@@ -2,7 +2,7 @@
 , fetchpatch
 , openblas, blas, lapack, opencv3, libzip, boost, protobuf, mpi
 , onebitSGDSupport ? false
-, cudaSupport ? false, cudaPackages ? {}, addOpenGLRunpath, cudatoolkit, nvidia_x11
+, cudaSupport ? false, cudaPackages ? {}, addHardwareRunpath, cudatoolkit, nvidia_x11
 , cudnnSupport ? cudaSupport
 }:
 
@@ -54,7 +54,7 @@ in stdenv.mkDerivation rec {
                 'SetTotalBytesLimit(limit)'
   '';
 
-  nativeBuildInputs = [ cmake ] ++ lib.optional cudaSupport addOpenGLRunpath;
+  nativeBuildInputs = [ cmake ] ++ lib.optional cudaSupport addHardwareRunpath;
 
   # Force OpenMPI to use g++ in PATH.
   OMPI_CXX = "g++";
@@ -115,7 +115,7 @@ in stdenv.mkDerivation rec {
 
   postFixup = lib.optionalString cudaSupport ''
     for lib in $out/lib/*; do
-      addOpenGLRunpath "$lib"
+      addHardwareRunpath "$lib"
     done
   '';
 
diff --git a/pkgs/applications/science/math/mathematica/generic.nix b/pkgs/applications/science/math/mathematica/generic.nix
index f8e6555d7632..af8db20ca02e 100644
--- a/pkgs/applications/science/math/mathematica/generic.nix
+++ b/pkgs/applications/science/math/mathematica/generic.nix
@@ -1,4 +1,4 @@
-{ addOpenGLRunpath
+{ addHardwareRunpath
 , autoPatchelfHook
 , lib
 , makeWrapper
@@ -56,7 +56,7 @@ let cudaEnv = symlinkJoin {
         cuda_cudart cuda_nvcc libcublas libcufft libcurand libcusparse
       ];
       postBuild = ''
-        ln -s ${addOpenGLRunpath.driverLink}/lib/libcuda.so $out/lib
+        ln -s ${addHardwareRunpath.driverLink}/lib/libcuda.so $out/lib
         ln -s lib $out/lib64
       '';
     };
@@ -67,7 +67,7 @@ in stdenv.mkDerivation {
   nativeBuildInputs = [
     autoPatchelfHook
     makeWrapper
-  ] ++ lib.optional cudaSupport addOpenGLRunpath;
+  ] ++ lib.optional cudaSupport addHardwareRunpath;
 
   buildInputs = [
     alsa-lib
@@ -129,8 +129,8 @@ in stdenv.mkDerivation {
     "--set QT_QPA_PLATFORM xcb"
   ] ++ lib.optionals cudaSupport [
     "--set CUDA_PATH ${cudaEnv}"
-    "--set NVIDIA_DRIVER_LIBRARY_PATH ${addOpenGLRunpath.driverLink}/lib/libnvidia-tls.so"
-    "--set CUDA_LIBRARY_PATH ${addOpenGLRunpath.driverLink}/lib/libcuda.so"
+    "--set NVIDIA_DRIVER_LIBRARY_PATH ${addHardwareRunpath.driverLink}/lib/libnvidia-tls.so"
+    "--set CUDA_LIBRARY_PATH ${addHardwareRunpath.driverLink}/lib/libcuda.so"
   ];
 
   unpackPhase = ''
diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index 6ae5759f6d16..e620b6b553c8 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -6,7 +6,7 @@
 , targetPlatform
 , unzip
 , appimage-run
-, addOpenGLRunpath
+, addHardwareRunpath
 , libGLU
 , xorg
 , buildFHSUserEnv
@@ -25,7 +25,7 @@ let
       pname = "davinci-resolve";
       version = "17.4.3";
 
-      nativeBuildInputs = [ unzip appimage-run addOpenGLRunpath ];
+      nativeBuildInputs = [ unzip appimage-run addHardwareRunpath ];
 
       # Pretty sure, there are missing dependencies ...
       buildInputs = [ libGLU xorg.libXxf86vm ];
@@ -117,14 +117,14 @@ let
       postFixup = ''
         for program in $out/bin/*; do
           isELF "$program" || continue
-          addOpenGLRunpath "$program"
+          addHardwareRunpath "$program"
         done
 
         for program in $out/libs/*; do
           isELF "$program" || continue
           if [[ "$program" != *"libcudnn_cnn_infer"* ]];then
             echo $program
-            addOpenGLRunpath "$program"
+            addHardwareRunpath "$program"
           fi
         done
       '';
diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 01a2d973bf3d..940947990db3 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -2,7 +2,7 @@
 , lib
 , stdenv
 , fetchFromGitHub
-, addOpenGLRunpath
+, addHardwareRunpath
 , docutils
 , perl
 , pkg-config
@@ -124,7 +124,7 @@ in stdenv.mkDerivation rec {
     ++ lib.optional (!swiftSupport) "--disable-macos-cocoa-cb";
 
   nativeBuildInputs = [
-    addOpenGLRunpath
+    addHardwareRunpath
     docutils
     perl
     pkg-config
@@ -198,9 +198,9 @@ in stdenv.mkDerivation rec {
   '';
 
   # Set RUNPATH so that libcuda in /run/opengl-driver(-32)/lib can be found.
-  # See the explanation in addOpenGLRunpath.
+  # See the explanation in addHardwareRunpath.
   postFixup = lib.optionalString stdenv.isLinux ''
-    addOpenGLRunpath $out/bin/mpv
+    addHardwareRunpath $out/bin/mpv
   '';
 
   passthru = {
diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index 044967b2e526..24062c4e397b 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -3,7 +3,7 @@
 , stdenv
 , mkDerivation
 , fetchFromGitHub
-, addOpenGLRunpath
+, addHardwareRunpath
 , cmake
 , fdk_aac
 , ffmpeg_4
@@ -62,7 +62,7 @@ mkDerivation rec {
   ];
 
   nativeBuildInputs = [
-    addOpenGLRunpath
+    addHardwareRunpath
     cmake
     pkg-config
     wrapGAppsHook
@@ -128,8 +128,8 @@ mkDerivation rec {
   '';
 
   postFixup = lib.optionalString stdenv.isLinux ''
-    addOpenGLRunpath $out/lib/lib*.so
-    addOpenGLRunpath $out/lib/obs-plugins/*.so
+    addHardwareRunpath $out/lib/lib*.so
+    addHardwareRunpath $out/lib/obs-plugins/*.so
   '';
 
   meta = with lib; {
diff --git a/pkgs/applications/virtualization/libnvidia-container/default.nix b/pkgs/applications/virtualization/libnvidia-container/default.nix
index c74416ac33ba..e03f99659633 100644
--- a/pkgs/applications/virtualization/libnvidia-container/default.nix
+++ b/pkgs/applications/virtualization/libnvidia-container/default.nix
@@ -1,6 +1,6 @@
 { stdenv
 , lib
-, addOpenGLRunpath
+, addHardwareRunpath
 , fetchFromGitHub
 , pkg-config
 , libelf
@@ -101,7 +101,7 @@ stdenv.mkDerivation rec {
 
   postInstall =
     let
-      inherit (addOpenGLRunpath) driverLink;
+      inherit (addHardwareRunpath) driverLink;
       libraryPath = lib.makeLibraryPath [ "$out" driverLink "${driverLink}-32" ];
     in
     ''
diff --git a/pkgs/build-support/add-opengl-runpath/setup-hook.sh b/pkgs/build-support/add-opengl-runpath/setup-hook.sh
index e556e7ead2a7..e14aafbd829a 100644
--- a/pkgs/build-support/add-opengl-runpath/setup-hook.sh
+++ b/pkgs/build-support/add-opengl-runpath/setup-hook.sh
@@ -5,7 +5,7 @@
 # actually sets RUNPATH not RPATH, which applies only to dependencies of the binary
 # it set on (including for dlopen), so the RUNPATH must indeed be set on these
 # libraries and would not work if set only on executables.
-addOpenGLRunpath() {
+addHardwareRunpath() {
     local forceRpath=
 
     while [ $# -gt 0 ]; do
@@ -13,7 +13,7 @@ addOpenGLRunpath() {
             --) shift; break;;
             --force-rpath) shift; forceRpath=1;;
             --*)
-                echo "addOpenGLRunpath: ERROR: Invalid command line" \
+                echo "addHardwareRunpath: ERROR: Invalid command line" \
                      "argument: $1" >&2
                 return 1;;
             *) break;;
diff --git a/pkgs/development/compilers/cudatoolkit/auto-add-opengl-runpath-hook.sh b/pkgs/development/compilers/cudatoolkit/auto-add-opengl-runpath-hook.sh
index 0b0da336514a..4967b585eea2 100644
--- a/pkgs/development/compilers/cudatoolkit/auto-add-opengl-runpath-hook.sh
+++ b/pkgs/development/compilers/cudatoolkit/auto-add-opengl-runpath-hook.sh
@@ -4,7 +4,7 @@ echo "Sourcing auto-add-opengl-runpath-hook"
 autoAddOpenGLRunpathPhase  () {
     # TODO: support multiple outputs
     for file in $(find ${out,lib,bin} -type f); do
-        addOpenGLRunpath $file
+        addHardwareRunpath $file
     done
 }
 
diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
index 6375c513f411..964a0d92f3d5 100644
--- a/pkgs/development/compilers/cudatoolkit/common.nix
+++ b/pkgs/development/compilers/cudatoolkit/common.nix
@@ -5,7 +5,7 @@ args@
 , name ? ""
 , developerProgram ? false
 , runPatches ? []
-, addOpenGLRunpath
+, addHardwareRunpath
 , alsa-lib
 , expat
 , fetchurl
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "lib" "doc" ];
 
-  nativeBuildInputs = [ perl makeWrapper addOpenGLRunpath ];
+  nativeBuildInputs = [ perl makeWrapper addHardwareRunpath ];
   buildInputs = [ gdk-pixbuf ]; # To get $GDK_PIXBUF_MODULE_FILE via setup-hook
   runtimeDependencies = [
     ncurses5 expat python27 zlib glibc
@@ -220,15 +220,15 @@ stdenv.mkDerivation rec {
 
   # Set RPATH so that libcuda and other libraries in
   # /run/opengl-driver(-32)/lib can be found. See the explanation in
-  # addOpenGLRunpath.  Don't try to figure out which libraries really need
+  # addHardwareRunpath.  Don't try to figure out which libraries really need
   # it, just patch all (but not the stubs libraries). Note that
   # --force-rpath prevents changing RPATH (set above) to RUNPATH.
   postFixup = ''
-    addOpenGLRunpath --force-rpath {$out,$lib}/lib/lib*.so
+    addHardwareRunpath --force-rpath {$out,$lib}/lib/lib*.so
   '' + lib.optionalString (lib.versionAtLeast version "11") ''
-    addOpenGLRunpath $out/cuda_sanitizer_api/compute-sanitizer/*
-    addOpenGLRunpath $out/cuda_sanitizer_api/compute-sanitizer/x86/*
-    addOpenGLRunpath $out/target-linux-x64/*
+    addHardwareRunpath $out/cuda_sanitizer_api/compute-sanitizer/*
+    addHardwareRunpath $out/cuda_sanitizer_api/compute-sanitizer/x86/*
+    addHardwareRunpath $out/target-linux-x64/*
   '';
 
   # cuda-gdb doesn't run correctly when not using sandboxing, so
diff --git a/pkgs/development/compilers/cudatoolkit/redist/overrides.nix b/pkgs/development/compilers/cudatoolkit/redist/overrides.nix
index bcf16db6e12e..97e6c5e478f3 100644
--- a/pkgs/development/compilers/cudatoolkit/redist/overrides.nix
+++ b/pkgs/development/compilers/cudatoolkit/redist/overrides.nix
@@ -21,7 +21,7 @@ in (lib.filterAttrs (attr: _: (prev ? "${attr}")) {
   ];
 
   cuda_nvprof = prev.cuda_nvprof.overrideAttrs (oldAttrs: {
-    nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ pkgs.addOpenGLRunpath ];
+    nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ pkgs.addHardwareRunpath ];
     buildInputs = oldAttrs.buildInputs ++ [ prev.cuda_cupti ];
     # libcuda needs to be resolved during runtime
     autoPatchelfIgnoreMissingDeps = true;
@@ -49,7 +49,7 @@ in (lib.filterAttrs (attr: _: (prev ? "${attr}")) {
 
   nsight_systems = prev.nsight_systems.overrideAttrs (oldAttrs: {
     nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [
-      pkgs.addOpenGLRunpath
+      pkgs.addHardwareRunpath
       pkgs.qt5.wrapQtAppsHook
     ];
     buildInputs = oldAttrs.buildInputs ++ [
diff --git a/pkgs/development/libraries/ffmpeg-full/default.nix b/pkgs/development/libraries/ffmpeg-full/default.nix
index e4c6d4b013c6..e6798a63546f 100644
--- a/pkgs/development/libraries/ffmpeg-full/default.nix
+++ b/pkgs/development/libraries/ffmpeg-full/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, buildPackages, ffmpeg, addOpenGLRunpath, pkg-config, perl, texinfo, yasm
+{ lib, stdenv, buildPackages, ffmpeg, addHardwareRunpath, pkg-config, perl, texinfo, yasm
 /*
  *  Licensing options (yes some are listed twice, filters and such are not listed)
  */
@@ -435,7 +435,7 @@ stdenv.mkDerivation rec {
     "--cxx=clang++"
   ];
 
-  nativeBuildInputs = [ addOpenGLRunpath perl pkg-config texinfo yasm ];
+  nativeBuildInputs = [ addHardwareRunpath perl pkg-config texinfo yasm ];
 
   buildInputs = [
     bzip2 celt dav1d fontconfig freetype frei0r fribidi game-music-emu gnutls gsm
@@ -475,9 +475,9 @@ stdenv.mkDerivation rec {
 
   postFixup = optionalString stdenv.isLinux ''
     # Set RUNPATH so that libnvcuvid and libcuda in /run/opengl-driver(-32)/lib can be found.
-    # See the explanation in addOpenGLRunpath.
-    addOpenGLRunpath $out/lib/libavcodec.so
-    addOpenGLRunpath $out/lib/libavutil.so
+    # See the explanation in addHardwareRunpath.
+    addHardwareRunpath $out/lib/libavcodec.so
+    addHardwareRunpath $out/lib/libavutil.so
   '';
 
   enableParallelBuilding = true;
diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 594adc046306..fe6714468702 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, buildPackages, fetchurl, pkg-config, addOpenGLRunpath, perl, texinfo, yasm
+{ lib, stdenv, buildPackages, fetchurl, pkg-config, addHardwareRunpath, perl, texinfo, yasm
 , alsa-lib, bzip2, fontconfig, freetype, gnutls, libiconv, lame, libass, libogg
 , libssh, libtheora, libva, libdrm, libvorbis, xz, soxr
 , x264, x265, xvidcore, zimg, zlib, libopus, speex, nv-codec-headers, dav1d
@@ -150,7 +150,7 @@ stdenv.mkDerivation rec {
   ] ++ optional stdenv.cc.isClang "--cc=clang");
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [ addOpenGLRunpath perl pkg-config texinfo yasm ];
+  nativeBuildInputs = [ addHardwareRunpath perl pkg-config texinfo yasm ];
 
   buildInputs = [
     bzip2 fontconfig freetype gnutls libiconv lame libass libogg libssh libtheora
@@ -189,9 +189,9 @@ stdenv.mkDerivation rec {
     done
   '' + optionalString stdenv.isLinux ''
     # Set RUNPATH so that libnvcuvid and libcuda in /run/opengl-driver(-32)/lib can be found.
-    # See the explanation in addOpenGLRunpath.
-    addOpenGLRunpath $out/lib/libavcodec.so
-    addOpenGLRunpath $out/lib/libavutil.so
+    # See the explanation in addHardwareRunpath.
+    addHardwareRunpath $out/lib/libavcodec.so
+    addHardwareRunpath $out/lib/libavutil.so
   '';
 
   installFlags = [ "install-man" ];
diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index e9f324b24533..7a8d78362d3d 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -79,7 +79,7 @@
 , mjpegtools
 , libGLU
 , libGL
-, addOpenGLRunpath
+, addHardwareRunpath
 , libintl
 , game-music-emu
 , openssl
@@ -115,7 +115,7 @@ stdenv.mkDerivation rec {
     # Add fallback paths for nvidia userspace libraries
     (substituteAll {
       src = ./fix-paths.patch;
-      inherit (addOpenGLRunpath) driverLink;
+      inherit (addHardwareRunpath) driverLink;
     })
   ];
 
diff --git a/pkgs/development/libraries/libglvnd/default.nix b/pkgs/development/libraries/libglvnd/default.nix
index 46a3d9e40308..51d2348aebca 100644
--- a/pkgs/development/libraries/libglvnd/default.nix
+++ b/pkgs/development/libraries/libglvnd/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, fetchFromGitLab
-, autoreconfHook, pkg-config, python3, addOpenGLRunpath
+, autoreconfHook, pkg-config, python3, addHardwareRunpath
 , libX11, libXext, xorgproto
 }:
 
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-yXSuG8UwD5KZbn4ysDStTdOGD4uHigjOhazlHT9ndNs=";
   };
 
-  nativeBuildInputs = [ autoreconfHook pkg-config python3 addOpenGLRunpath ];
+  nativeBuildInputs = [ autoreconfHook pkg-config python3 addHardwareRunpath ];
   buildInputs = [ libX11 libXext xorgproto ];
 
   postPatch = lib.optionalString stdenv.isDarwin ''
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   NIX_CFLAGS_COMPILE = toString ([
     "-UDEFAULT_EGL_VENDOR_CONFIG_DIRS"
     # FHS paths are added so that non-NixOS applications can find vendor files.
-    "-DDEFAULT_EGL_VENDOR_CONFIG_DIRS=\"${addOpenGLRunpath.driverLink}/share/glvnd/egl_vendor.d:/etc/glvnd/egl_vendor.d:/usr/share/glvnd/egl_vendor.d\""
+    "-DDEFAULT_EGL_VENDOR_CONFIG_DIRS=\"${addHardwareRunpath.driverLink}/share/glvnd/egl_vendor.d:/etc/glvnd/egl_vendor.d:/usr/share/glvnd/egl_vendor.d\""
 
     "-Wno-error=array-bounds"
   ] ++ lib.optional stdenv.cc.isClang "-Wno-error");
@@ -47,10 +47,10 @@ stdenv.mkDerivation rec {
   # Note that libEGL does not need it because it uses driver config files which should
   # contain absolute paths to libraries.
   postFixup = ''
-    addOpenGLRunpath $out/lib/libGLX.so
+    addHardwareRunpath $out/lib/libGLX.so
   '';
 
-  passthru = { inherit (addOpenGLRunpath) driverLink; };
+  passthru = { inherit (addHardwareRunpath) driverLink; };
 
   meta = with lib; {
     description = "The GL Vendor-Neutral Dispatch library";
diff --git a/pkgs/development/libraries/nvidia-vaapi-driver/default.nix b/pkgs/development/libraries/nvidia-vaapi-driver/default.nix
index 3554457d3f27..c1f58cecc096 100644
--- a/pkgs/development/libraries/nvidia-vaapi-driver/default.nix
+++ b/pkgs/development/libraries/nvidia-vaapi-driver/default.nix
@@ -8,7 +8,7 @@
 , gst_all_1
 , nv-codec-headers-11
 , libva
-, addOpenGLRunpath
+, addHardwareRunpath
 }:
 
 stdenv.mkDerivation rec {
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    addOpenGLRunpath
+    addHardwareRunpath
   ];
 
   buildInputs = [
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
   ];
 
   postFixup = ''
-    addOpenGLRunpath "$out/lib/dri/nvidia_drv_video.so"
+    addHardwareRunpath "$out/lib/dri/nvidia_drv_video.so"
   '';
 
   meta = with lib;{
diff --git a/pkgs/development/libraries/ocl-icd/default.nix b/pkgs/development/libraries/ocl-icd/default.nix
index ea8e1841b0c1..1aa9489510ee 100644
--- a/pkgs/development/libraries/ocl-icd/default.nix
+++ b/pkgs/development/libraries/ocl-icd/default.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 , ruby
 , opencl-headers
-, addOpenGLRunpath
+, addHardwareRunpath
 , autoreconfHook
 }:
 
diff --git a/pkgs/development/libraries/openvino/default.nix b/pkgs/development/libraries/openvino/default.nix
index e3ebb97cbdff..cfe587cdce4e 100644
--- a/pkgs/development/libraries/openvino/default.nix
+++ b/pkgs/development/libraries/openvino/default.nix
@@ -1,5 +1,5 @@
 { lib
-, addOpenGLRunpath
+, addHardwareRunpath
 , autoPatchelfHook
 , stdenv
 , fetchFromGitHub
@@ -95,7 +95,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     autoPatchelfHook
-    addOpenGLRunpath
+    addHardwareRunpath
     unzip
   ];
 
@@ -114,7 +114,7 @@ stdenv.mkDerivation rec {
   postFixup = ''
     # Link to OpenCL
     find $out -type f \( -name '*.so' -or -name '*.so.*' \) | while read lib; do
-      addOpenGLRunpath "$lib"
+      addHardwareRunpath "$lib"
     done
   '';
 
diff --git a/pkgs/development/libraries/rocm-opencl-runtime/default.nix b/pkgs/development/libraries/rocm-opencl-runtime/default.nix
index fc5f8fba5250..5ddb929fed2d 100644
--- a/pkgs/development/libraries/rocm-opencl-runtime/default.nix
+++ b/pkgs/development/libraries/rocm-opencl-runtime/default.nix
@@ -2,7 +2,7 @@
 , lib
 , fetchFromGitHub
 , writeScript
-, addOpenGLRunpath
+, addHardwareRunpath
 , cmake
 , rocm-cmake
 , clang
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
   # Fix the ICD installation path for NixOS
   postPatch = ''
     substituteInPlace khronos/icd/loader/linux/icd_linux.c \
-      --replace 'ICD_VENDOR_PATH' '"${addOpenGLRunpath.driverLink}/etc/OpenCL/vendors/"'
+      --replace 'ICD_VENDOR_PATH' '"${addHardwareRunpath.driverLink}/etc/OpenCL/vendors/"'
   '';
 
   passthru.updateScript = writeScript "update.sh" ''
diff --git a/pkgs/development/libraries/rocm-runtime/default.nix b/pkgs/development/libraries/rocm-runtime/default.nix
index 563632b9d7f5..d5a31eb20b56 100644
--- a/pkgs/development/libraries/rocm-runtime/default.nix
+++ b/pkgs/development/libraries/rocm-runtime/default.nix
@@ -2,7 +2,7 @@
 , lib
 , fetchFromGitHub
 , writeScript
-, addOpenGLRunpath
+, addHardwareRunpath
 , cmake
 , pkg-config
 , xxd
diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
index 773d130ba735..4f2f1431853d 100644
--- a/pkgs/development/libraries/science/math/cudnn/generic.nix
+++ b/pkgs/development/libraries/science/math/cudnn/generic.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation {
   };
 
   # Check and normalize Runpath against DT_NEEDED using autoPatchelf.
-  # Prepend /run/opengl-driver/lib using addOpenGLRunpath for dlopen("libcudacuda.so")
+  # Prepend /run/opengl-driver/lib using addHardwareRunpath for dlopen("libcudacuda.so")
   nativeBuildInputs = [
     autoPatchelfHook
     autoAddOpenGLRunpathHook
diff --git a/pkgs/development/libraries/science/math/cutensor/generic.nix b/pkgs/development/libraries/science/math/cutensor/generic.nix
index e4cbf0ab7bf7..3477aac92212 100644
--- a/pkgs/development/libraries/science/math/cutensor/generic.nix
+++ b/pkgs/development/libraries/science/math/cutensor/generic.nix
@@ -4,7 +4,7 @@
 , cudatoolkit
 , fetchurl
 , autoPatchelfHook
-, addOpenGLRunpath
+, addHardwareRunpath
 
 , version
 , hash
@@ -28,7 +28,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     autoPatchelfHook
-    addOpenGLRunpath
+    addHardwareRunpath
   ];
 
   buildInputs = [
@@ -40,7 +40,7 @@ stdenv.mkDerivation {
   ];
 
   # Set RUNPATH so that libcuda in /run/opengl-driver(-32)/lib can be found.
-  # See the explanation in addOpenGLRunpath.
+  # See the explanation in addHardwareRunpath.
   installPhase = ''
     mkdir -p "$out" "$dev"
     mv include "$dev"
@@ -48,7 +48,7 @@ stdenv.mkDerivation {
 
     function finalRPathFixups {
       for lib in $out/lib/lib*.so; do
-        addOpenGLRunpath $lib
+        addHardwareRunpath $lib
       done
     }
     postFixupHooks+=(finalRPathFixups)
diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
index 9c83a1220e46..b9461fb839da 100644
--- a/pkgs/development/libraries/science/math/faiss/default.nix
+++ b/pkgs/development/libraries/science/math/faiss/default.nix
@@ -10,7 +10,7 @@
 , pythonPackages
 , blas
 , swig
-, addOpenGLRunpath
+, addHardwareRunpath
 , optLevel ? let
     optLevels =
       lib.optional stdenv.hostPlatform.avx2Support "avx2"
@@ -55,8 +55,8 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ cmake ] ++ lib.optionals cudaSupport [
     cudatoolkit
-    addOpenGLRunpath
-  ] ++ lib.optionals pythonSupport [
+    addHardwareRunpath
+  ] ++ lib.optional pythonSupport [
     pythonPackages.python
   ];
 
@@ -94,8 +94,8 @@ stdenv.mkDerivation {
   '';
 
   fixupPhase = lib.optionalString (pythonSupport && cudaSupport) ''
-    addOpenGLRunpath $out/${pythonPackages.python.sitePackages}/faiss/*.so
-    addOpenGLRunpath $demos/bin/*
+    addHardwareRunpath $out/${pythonPackages.python.sitePackages}/faiss/*.so
+    addHardwareRunpath $demos/bin/*
   '';
 
   passthru = {
diff --git a/pkgs/development/libraries/science/math/libtorch/bin.nix b/pkgs/development/libraries/science/math/libtorch/bin.nix
index f9b454a6f115..8885138a1a9c 100644
--- a/pkgs/development/libraries/science/math/libtorch/bin.nix
+++ b/pkgs/development/libraries/science/math/libtorch/bin.nix
@@ -4,7 +4,7 @@
 , lib
 , libcxx
 
-, addOpenGLRunpath
+, addHardwareRunpath
 , patchelf
 , fixDarwinDylibNames
 
@@ -30,7 +30,7 @@ in stdenv.mkDerivation {
 
   nativeBuildInputs =
     if stdenv.isDarwin then [ fixDarwinDylibNames ]
-    else [ patchelf ] ++ lib.optionals cudaSupport [ addOpenGLRunpath ];
+    else [ patchelf ] ++ lib.optionals cudaSupport [ addHardwareRunpath ];
 
   dontBuild = true;
   dontConfigure = true;
@@ -63,7 +63,7 @@ in stdenv.mkDerivation {
       echo "setting rpath for $lib..."
       patchelf --set-rpath "${rpath}:$out/lib" "$lib"
       ${lib.optionalString cudaSupport ''
-        addOpenGLRunpath "$lib"
+        addHardwareRunpath "$lib"
       ''}
     done
   '' + lib.optionalString stdenv.isDarwin ''
diff --git a/pkgs/development/libraries/science/math/nccl/default.nix b/pkgs/development/libraries/science/math/nccl/default.nix
index 41dddf2391ac..754be6147e3f 100644
--- a/pkgs/development/libraries/science/math/nccl/default.nix
+++ b/pkgs/development/libraries/science/math/nccl/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, which, cudatoolkit, addOpenGLRunpath }:
+{ lib, stdenv, fetchFromGitHub, which, cudatoolkit, addHardwareRunpath }:
 
 stdenv.mkDerivation rec {
   name = "nccl-${version}-cuda-${cudatoolkit.majorVersion}";
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" ];
 
-  nativeBuildInputs = [ which addOpenGLRunpath ];
+  nativeBuildInputs = [ which addHardwareRunpath ];
 
   buildInputs = [ cudatoolkit ];
 
@@ -30,8 +30,8 @@ stdenv.mkDerivation rec {
     moveToOutput lib/libnccl_static.a $dev
 
     # Set RUNPATH so that libnvidia-ml in /run/opengl-driver(-32)/lib can be found.
-    # See the explanation in addOpenGLRunpath.
-    addOpenGLRunpath $out/lib/lib*.so
+    # See the explanation in addHardwareRunpath.
+    addHardwareRunpath $out/lib/lib*.so
   '';
 
   NIX_CFLAGS_COMPILE = [ "-Wno-unused-function" ];
diff --git a/pkgs/development/libraries/vulkan-loader/default.nix b/pkgs/development/libraries/vulkan-loader/default.nix
index 0c3e48289cbc..7675c05c6caa 100644
--- a/pkgs/development/libraries/vulkan-loader/default.nix
+++ b/pkgs/development/libraries/vulkan-loader/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, cmake, pkg-config, libX11, libxcb
-, libXrandr, wayland, moltenvk, vulkan-headers, addOpenGLRunpath }:
+, libXrandr, wayland, moltenvk, vulkan-headers, addHardwareRunpath }:
 
 stdenv.mkDerivation rec {
   pname = "vulkan-loader";
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [ "-DCMAKE_INSTALL_INCLUDEDIR=${vulkan-headers}/include" ]
     ++ lib.optional stdenv.isDarwin "-DSYSCONFDIR=${moltenvk}/share"
-    ++ lib.optional stdenv.isLinux "-DSYSCONFDIR=${addOpenGLRunpath.driverLink}/share"
+    ++ lib.optional stdenv.isLinux "-DSYSCONFDIR=${addHardwareRunpath.driverLink}/share"
     ++ lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) "-DUSE_GAS=OFF";
 
   outputs = [ "out" "dev" ];
diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index 9a03680e3224..63da0536a604 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -60,7 +60,7 @@
 , xdg-dbus-proxy
 , substituteAll
 , glib
-, addOpenGLRunpath
+, addHardwareRunpath
 , enableGeoLocation ? true
 , withLibsecret ? true
 , systemdSupport ? stdenv.isLinux
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     (substituteAll {
       src = ./fix-bubblewrap-paths.patch;
       inherit (builtins) storeDir;
-      inherit (addOpenGLRunpath) driverLink;
+      inherit (addHardwareRunpath) driverLink;
     })
 
     ./libglvnd-headers.patch
diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
index aba974e02704..939c4402b29f 100644
--- a/pkgs/development/python-modules/cupy/default.nix
+++ b/pkgs/development/python-modules/cupy/default.nix
@@ -2,7 +2,7 @@
 , fetchPypi, isPy3k, cython
 , fastrlock, numpy, six, wheel, pytestCheckHook, mock, setuptools
 , cudaPackages
-, addOpenGLRunpath
+, addHardwareRunpath
 }:
 
 let
@@ -29,7 +29,7 @@ in buildPythonPackage rec {
   '';
 
   nativeBuildInputs = [
-    addOpenGLRunpath
+    addHardwareRunpath
     cython
   ];
 
@@ -58,7 +58,7 @@ in buildPythonPackage rec {
 
   postFixup = ''
     find $out -type f \( -name '*.so' -or -name '*.so.*' \) | while read lib; do
-      addOpenGLRunpath "$lib"
+      addHardwareRunpath "$lib"
     done
   '';
 
diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
index a041edbd2cc6..77de25e18ccf 100644
--- a/pkgs/development/python-modules/jaxlib/bin.nix
+++ b/pkgs/development/python-modules/jaxlib/bin.nix
@@ -14,7 +14,7 @@
 #   * https://github.com/google/jax/issues/5723#issuecomment-913038780
 
 { absl-py
-, addOpenGLRunpath
+, addHardwareRunpath
 , autoPatchelfHook
 , buildPythonPackage
 , config
@@ -98,7 +98,7 @@ buildPythonPackage rec {
 
   # Prebuilt wheels are dynamically linked against things that nix can't find.
   # Run `autoPatchelfHook` to automagically fix them.
-  nativeBuildInputs = [ autoPatchelfHook ] ++ lib.optional cudaSupport addOpenGLRunpath;
+  nativeBuildInputs = [ autoPatchelfHook ] ++ lib.optional cudaSupport addHardwareRunpath;
   # Dynamic link dependencies
   buildInputs = [ stdenv.cc.cc ];
 
@@ -114,7 +114,7 @@ buildPythonPackage rec {
   preInstallCheck = lib.optional cudaSupport ''
     shopt -s globstar
 
-    addOpenGLRunpath $out/**/*.so
+    addHardwareRunpath $out/**/*.so
 
     for file in $out/**/*.so; do
       rpath=$(patchelf --print-rpath $file)
diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
index c745737d3523..6964ba90aa9c 100644
--- a/pkgs/development/python-modules/jaxlib/default.nix
+++ b/pkgs/development/python-modules/jaxlib/default.nix
@@ -3,7 +3,7 @@
 , stdenv
 
   # Build-time dependencies:
-, addOpenGLRunpath
+, addHardwareRunpath
 , bazel_5
 , binutils
 , buildBazelPackage
@@ -303,12 +303,12 @@ buildPythonPackage {
     ln -s ${cudatoolkit}/bin/ptxas $out/bin/ptxas
 
     find $out -type f \( -name '*.so' -or -name '*.so.*' \) | while read lib; do
-      addOpenGLRunpath "$lib"
+      addHardwareRunpath "$lib"
       patchelf --set-rpath "${cudatoolkit}/lib:${cudatoolkit.lib}/lib:${cudnn}/lib:${nccl}/lib:$(patchelf --print-rpath "$lib")" "$lib"
     done
   '';
 
-  nativeBuildInputs = lib.optional cudaSupport addOpenGLRunpath;
+  nativeBuildInputs = lib.optional cudaSupport addHardwareRunpath;
 
   propagatedBuildInputs = [
     absl-py
diff --git a/pkgs/development/python-modules/libgpuarray/default.nix b/pkgs/development/python-modules/libgpuarray/default.nix
index 89a83df42684..727992f7c2f5 100644
--- a/pkgs/development/python-modules/libgpuarray/default.nix
+++ b/pkgs/development/python-modules/libgpuarray/default.nix
@@ -1,6 +1,6 @@
 { stdenv
 , lib
-, addOpenGLRunpath
+, addHardwareRunpath
 , buildPythonPackage
 , fetchFromGitHub
 , cmake
@@ -53,7 +53,7 @@ buildPythonPackage rec {
 
     fixRunPath $out/lib/libgpuarray.so
   '' + lib.optionalString cudaSupport ''
-    addOpenGLRunpath $out/lib/libgpuarray.so
+    addHardwareRunpath $out/lib/libgpuarray.so
   '';
 
   propagatedBuildInputs = [
@@ -65,7 +65,7 @@ buildPythonPackage rec {
   nativeBuildInputs = [
     cmake
   ] ++ lib.optionals cudaSupport [
-    addOpenGLRunpath
+    addHardwareRunpath
   ];
 
 
diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index 965130658c44..05051d4235f6 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -13,7 +13,7 @@
 , substituteAll
 
 # CUDA-only dependencies:
-, addOpenGLRunpath ? null
+, addHardwareRunpath ? null
 , cudaPackages ? {}
 
 # CUDA flags:
@@ -41,7 +41,7 @@ in buildPythonPackage rec {
   NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-I${lib.getDev libcxx}/include/c++/v1";
 
   nativeBuildInputs = lib.optionals cudaSupport [
-    addOpenGLRunpath
+    addHardwareRunpath
   ];
 
   propagatedBuildInputs = [
@@ -65,7 +65,7 @@ in buildPythonPackage rec {
 
   postFixup = lib.optionalString cudaSupport ''
     find $out -type f \( -name '*.so' -or -name '*.so.*' \) | while read lib; do
-      addOpenGLRunpath "$lib"
+      addHardwareRunpath "$lib"
       patchelf --set-rpath "${cudatoolkit}/lib:${cudatoolkit.lib}/lib:$(patchelf --print-rpath "$lib")" "$lib"
     done
   '';
diff --git a/pkgs/development/python-modules/pycuda/default.nix b/pkgs/development/python-modules/pycuda/default.nix
index c0ea080396bd..db7d8fcca87c 100644
--- a/pkgs/development/python-modules/pycuda/default.nix
+++ b/pkgs/development/python-modules/pycuda/default.nix
@@ -1,5 +1,5 @@
 { buildPythonPackage
-, addOpenGLRunpath
+, addHardwareRunpath
 , fetchPypi
 , fetchFromGitHub
 , Mako
@@ -46,7 +46,7 @@ buildPythonPackage rec {
   postFixup = ''
     find $out/lib -type f \( -name '*.so' -or -name '*.so.*' \) | while read lib; do
       echo "setting opengl runpath for $lib..."
-      addOpenGLRunpath "$lib"
+      addHardwareRunpath "$lib"
     done
   '';
 
@@ -58,7 +58,7 @@ buildPythonPackage rec {
   '';
 
   nativeBuildInputs = [
-    addOpenGLRunpath
+    addHardwareRunpath
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
index ca3c818d34af..ef958aeeffaa 100644
--- a/pkgs/development/python-modules/tensorflow/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/bin.nix
@@ -27,7 +27,7 @@
 , python
 , keras-applications
 , keras-preprocessing
-, addOpenGLRunpath
+, addHardwareRunpath
 , astunparse
 , flatbuffers
 , h5py
@@ -82,7 +82,7 @@ in buildPythonPackage {
     ++ lib.optionals (pythonOlder "3.4") [ backports_weakref ];
 
   # remove patchelfUnstable once patchelf 0.14 with https://github.com/NixOS/patchelf/pull/256 becomes the default
-  nativeBuildInputs = [ wheel ] ++ lib.optionals cudaSupport [ addOpenGLRunpath patchelfUnstable ];
+  nativeBuildInputs = [ wheel ] ++ lib.optionals cudaSupport [ addHardwareRunpath patchelfUnstable ];
 
   preConfigure = ''
     unset SOURCE_DATE_EPOCH
@@ -166,7 +166,7 @@ in buildPythonPackage {
         chmod a+rx "$lib"
         patchelf --set-rpath "$rrPath" "$lib"
         ${lib.optionalString cudaSupport ''
-          addOpenGLRunpath "$lib"
+          addHardwareRunpath "$lib"
         ''}
       done
     '';
diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index c8308b2f80ac..f75021f811c7 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -1,5 +1,5 @@
 { stdenv, bazel_5, buildBazelPackage, isPy3k, lib, fetchFromGitHub, symlinkJoin
-, addOpenGLRunpath, fetchpatch, patchelfUnstable
+, addHardwareRunpath, fetchpatch, patchelfUnstable
 # Python deps
 , buildPythonPackage, pythonOlder, python
 # Python libraries
@@ -198,7 +198,7 @@ let
 
     nativeBuildInputs = [
       which pythonEnv cython perl protobuf-core
-    ] ++ lib.optional cudaSupport addOpenGLRunpath;
+    ] ++ lib.optional cudaSupport addHardwareRunpath;
 
     buildInputs = [
       jemalloc
@@ -407,7 +407,7 @@ let
 
       postFixup = lib.optionalString cudaSupport ''
         find $out -type f \( -name '*.so' -or -name '*.so.*' \) | while read lib; do
-          addOpenGLRunpath "$lib"
+          addHardwareRunpath "$lib"
         done
       '';
 
@@ -483,11 +483,11 @@ in buildPythonPackage {
   ];
 
   # remove patchelfUnstable once patchelf 0.14 with https://github.com/NixOS/patchelf/pull/256 becomes the default
-  nativeBuildInputs = lib.optionals cudaSupport [ addOpenGLRunpath patchelfUnstable ];
+  nativeBuildInputs = lib.optionals cudaSupport [ addHardwareRunpath patchelfUnstable ];
 
   postFixup = lib.optionalString cudaSupport ''
     find $out -type f \( -name '*.so' -or -name '*.so.*' \) | while read lib; do
-      addOpenGLRunpath "$lib"
+      addHardwareRunpath "$lib"
 
       patchelf --set-rpath "${cudatoolkit}/lib:${cudatoolkit.lib}/lib:${cudnn}/lib:${nccl}/lib:$(patchelf --print-rpath "$lib")" "$lib"
     done
diff --git a/pkgs/development/python-modules/torch/bin.nix b/pkgs/development/python-modules/torch/bin.nix
index ac83f1015726..b2269f2f4350 100644
--- a/pkgs/development/python-modules/torch/bin.nix
+++ b/pkgs/development/python-modules/torch/bin.nix
@@ -6,7 +6,7 @@
 , isPy39
 , isPy310
 , python
-, addOpenGLRunpath
+, addHardwareRunpath
 , future
 , numpy
 , patchelf
@@ -34,7 +34,7 @@ in buildPythonPackage {
   src = fetchurl srcs."${stdenv.system}-${pyVerNoDot}" or unsupported;
 
   nativeBuildInputs = [
-    addOpenGLRunpath
+    addHardwareRunpath
     patchelf
   ];
 
@@ -58,7 +58,7 @@ in buildPythonPackage {
     find $out/${python.sitePackages}/torch/lib -type f \( -name '*.so' -or -name '*.so.*' \) | while read lib; do
       echo "setting rpath for $lib..."
       patchelf --set-rpath "${rpath}:$out/${python.sitePackages}/torch/lib" "$lib"
-      addOpenGLRunpath "$lib"
+      addHardwareRunpath "$lib"
     done
   '';
 
diff --git a/pkgs/development/tools/hover/default.nix b/pkgs/development/tools/hover/default.nix
index f42bd44c50e2..9ba54ab27857 100644
--- a/pkgs/development/tools/hover/default.nix
+++ b/pkgs/development/tools/hover/default.nix
@@ -9,7 +9,7 @@
 , writeScript
 , xorg
 , libglvnd
-, addOpenGLRunpath
+, addHardwareRunpath
 , makeWrapper
 , gcc
 , go
@@ -55,7 +55,7 @@ let
       sha256 = "sha256-ch59Wx4g72u7x99807ppURI4I+5aJ/W8Zr35q8X68v4=";
     };
 
-    nativeBuildInputs = [ addOpenGLRunpath makeWrapper ];
+    nativeBuildInputs = [ addHardwareRunpath makeWrapper ];
 
     buildInputs = libs;
 
@@ -79,7 +79,7 @@ let
     '';
 
     postFixup = ''
-      addOpenGLRunpath $out/bin/hover
+      addHardwareRunpath $out/bin/hover
     '';
   };
 
diff --git a/pkgs/servers/hqplayerd/default.nix b/pkgs/servers/hqplayerd/default.nix
index 37b60ce56aaf..c93ee7e51bd8 100644
--- a/pkgs/servers/hqplayerd/default.nix
+++ b/pkgs/servers/hqplayerd/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib
-, addOpenGLRunpath
+, addHardwareRunpath
 , alsa-lib
 , autoPatchelfHook
 , cairo
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     ${rpmextract}/bin/rpmextract $src
   '';
 
-  nativeBuildInputs = [ addOpenGLRunpath autoPatchelfHook rpmextract ];
+  nativeBuildInputs = [ addHardwareRunpath autoPatchelfHook rpmextract ];
 
   buildInputs = [
     alsa-lib
@@ -98,11 +98,11 @@ stdenv.mkDerivation rec {
       --replace "NetworkManager-wait-online.service" ""
   '';
 
-  # NB: addOpenGLRunpath needs to run _after_ autoPatchelfHook, which runs in
+  # NB: addHardwareRunpath needs to run _after_ autoPatchelfHook, which runs in
   # postFixup, so we tack it on here.
   doInstallCheck = true;
   installCheckPhase = ''
-    addOpenGLRunpath $out/bin/hqplayerd
+    addHardwareRunpath $out/bin/hqplayerd
     $out/bin/hqplayerd --version
   '';
 
diff --git a/pkgs/test/cuda/cuda-library-samples/generic.nix b/pkgs/test/cuda/cuda-library-samples/generic.nix
index f0c30d801a1c..753043d560c5 100644
--- a/pkgs/test/cuda/cuda-library-samples/generic.nix
+++ b/pkgs/test/cuda/cuda-library-samples/generic.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub
-, cmake, addOpenGLRunpath
+, cmake, addHardwareRunpath
 , cudatoolkit
 , cutensor
 }:
@@ -14,11 +14,11 @@ let
   };
   commonAttrs = {
     version = lib.strings.substring 0 7 rev + "-" + lib.versions.majorMinor cudatoolkit.version;
-    nativeBuildInputs = [ cmake addOpenGLRunpath ];
+    nativeBuildInputs = [ cmake addHardwareRunpath ];
     buildInputs = [ cudatoolkit ];
     postFixup = ''
       for exe in $out/bin/*; do
-        addOpenGLRunpath $exe
+        addHardwareRunpath $exe
       done
     '';
     meta = {
diff --git a/pkgs/test/cuda/cuda-samples/generic.nix b/pkgs/test/cuda/cuda-samples/generic.nix
index eeb3d6fcb520..01da10a8e53d 100644
--- a/pkgs/test/cuda/cuda-samples/generic.nix
+++ b/pkgs/test/cuda/cuda-samples/generic.nix
@@ -2,7 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , fetchpatch
-, addOpenGLRunpath
+, addHardwareRunpath
 , cudatoolkit
 , pkg-config
 , sha256
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     inherit sha256;
   };
 
-  nativeBuildInputs = [ pkg-config addOpenGLRunpath ];
+  nativeBuildInputs = [ pkg-config addHardwareRunpath ];
 
   buildInputs = [ cudatoolkit ];
 
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
 
   postFixup = ''
     for exe in $out/bin/*; do
-      addOpenGLRunpath $exe
+      addHardwareRunpath $exe
     done
   '';
 
diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
index 9639a7881f0f..b7f9145f6efd 100644
--- a/pkgs/tools/graphics/mangohud/default.nix
+++ b/pkgs/tools/graphics/mangohud/default.nix
@@ -29,7 +29,7 @@
 , glfw
 , nlohmann_json
 , xorg
-, addOpenGLRunpath
+, addHardwareRunpath
 , gamescopeSupport ? true # build mangoapp and mangohudctl
 }:
 
@@ -174,12 +174,12 @@ in stdenv.mkDerivation rec {
   # Vulkan applications without requiring MangoHud to be installed
   postFixup = ''
     wrapProgram "$out/bin/mangohud" \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ addOpenGLRunpath.driverLink ]} \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ addHardwareRunpath.driverLink ]} \
       --prefix XDG_DATA_DIRS : "$out/share"
   '' + lib.optionalString (gamescopeSupport) ''
     if [[ -e "$out/bin/mangoapp" ]]; then
       wrapProgram "$out/bin/mangoapp" \
-        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ addOpenGLRunpath.driverLink ]} \
+        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ addHardwareRunpath.driverLink ]} \
         --prefix XDG_DATA_DIRS : "$out/share"
     fi
   '';
diff --git a/pkgs/tools/system/nvtop/default.nix b/pkgs/tools/system/nvtop/default.nix
index 2240d72235ff..cef06ed83c18 100644
--- a/pkgs/tools/system/nvtop/default.nix
+++ b/pkgs/tools/system/nvtop/default.nix
@@ -7,14 +7,14 @@
 , cudatoolkit
 , libdrm
 , ncurses
-, addOpenGLRunpath
+, addHardwareRunpath
 , amd ? true
 , nvidia ? true
 }:
 
 let
   pname-suffix = if amd && nvidia then "" else if amd then "-amd" else "-nvidia";
-  nvidia-postFixup = "addOpenGLRunpath $out/bin/nvtop";
+  nvidia-postFixup = "addHardwareRunpath $out/bin/nvtop";
   libPath = lib.makeLibraryPath [ libdrm ncurses ];
   amd-postFixup = ''
     patchelf \
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
   ++ optional (!nvidia) "-DNVIDIA_SUPPORT=OFF"
   ++ optional amd "-DLibdrm_INCLUDE_DIRS=${libdrm}/lib/stubs/libdrm.so.2"
   ;
-  nativeBuildInputs = [ cmake gtest ] ++ lib.optional nvidia addOpenGLRunpath;
+  nativeBuildInputs = [ cmake gtest ] ++ lib.optional nvidia addHardwareRunpath;
   buildInputs = with lib; [ ncurses ]
     ++ optional nvidia cudatoolkit
     ++ optional amd libdrm
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ed22854c80cd..80feaa3880ee 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -54,6 +54,7 @@ mapAliases ({
   ### A ###
 
   accounts-qt = throw "'accounts-qt' has been renamed to/replaced by 'libsForQt5.accounts-qt'"; # Converted to throw 2022-02-22
+  addOpenGLRunpath = addHardwareRunpath; # Added 2022-10-15
   adobeReader = throw "'adobeReader' has been renamed to/replaced by 'adobe-reader'"; # Converted to throw 2022-02-22
   adobe_flex_sdk = throw "'adobe_flex_sdk' has been renamed to/replaced by 'apache-flex-sdk'"; # Converted to throw 2022-02-22
   adoptopenjdk-hotspot-bin-17 = throw "AdoptOpenJDK is now Temurin. Use temurin-bin-17"; # added 2022-07-02
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ede95bca17a6..6215b955b982 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -214,7 +214,7 @@ with pkgs;
 
   chkservice = callPackage ../tools/admin/chkservice { };
 
-  addOpenGLRunpath = callPackage ../build-support/add-opengl-runpath { };
+  addHardwareRunpath = callPackage ../build-support/add-opengl-runpath { };
 
   quickemu = callPackage ../development/quickemu { };
 
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 70d57672a0f5..601787fe7e3b 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -47,11 +47,11 @@ let
 
     nccl = final.callPackage ../development/libraries/science/math/nccl { };
 
-    autoAddOpenGLRunpathHook = final.callPackage ( { makeSetupHook, addOpenGLRunpath }:
+    autoAddOpenGLRunpathHook = final.callPackage ( { makeSetupHook, addHardwareRunpath }:
       makeSetupHook {
         name = "auto-add-opengl-runpath-hook";
         deps = [
-          addOpenGLRunpath
+          addHardwareRunpath
         ];
       } ../development/compilers/cudatoolkit/auto-add-opengl-runpath-hook.sh
     ) {};
