From: "Kanashimia" <chad@redpilled.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] blender: 2.93.5 -> 3.0.0
Date: Sat, 04 Dec 2021 03:59:43 +0000
Message-ID: <148550.patch.315e38ad37e7@nixpkgs.nixlore.dev>
In-Reply-To: <148550@nixpkgs.nixlore.dev>
References: <148550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148550/commits/315e38ad37e7681e00ea2bc7bef65e477dea139b
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/blender/2.93.nix    | 167 +++++++++++++++++++++
 pkgs/applications/misc/blender/default.nix |  33 ++--
 pkgs/top-level/all-packages.nix            |   2 +-
 3 files changed, 177 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/applications/misc/blender/2.93.nix

diff --git a/pkgs/applications/misc/blender/2.93.nix b/pkgs/applications/misc/blender/2.93.nix
new file mode 100644
index 000000000000..c9b4b94c7d99
--- /dev/null
+++ b/pkgs/applications/misc/blender/2.93.nix
@@ -0,0 +1,167 @@
+{ stdenv, lib, config, fetchzip, fetchurl, cmake, makeWrapper
+# Common:
+, alembic, boost, embree, ffmpeg, fftw, freetype, gettext
+, glew, gmp, ilmbase, jemalloc, libharu, libjpeg, libpng
+, libsamplerate, libsndfile, libtiff, opencolorio, openexr
+, openimagedenoise, openimageio2, openjpeg, opensubdiv
+, potrace, pugixml, python3, tbb, zlib
+
+# Linux specific:
+, libGL, libGLU, libX11, libXext, libXi, libXrender, libXxf86vm
+, openxr-loader, openvdb, openal, ocl-icd
+
+# Darwin specific:
+, Cocoa, CoreGraphics, ForceFeedback, llvmPackages, OpenAL, OpenGL, SDL
+
+# Optional:
+, jackaudioSupport ? false
+, libjack2
+
+, cudaSupport ? config.cudaSupport or false
+, cudatoolkit, addOpenGLRunpath
+
+, colladaSupport ? true
+, opencollada
+
+, spaceNavSupport ? stdenv.isLinux
+, libspnav
+}:
+
+let
+  optix = fetchzip {
+    # As a reference check the URL against this package in the ArchLinux repo
+    # and against what OpenShadingLanguage has in its github workflows
+    url = "https://developer.download.nvidia.com/redist/optix/v7.0/OptiX-7.0.0-include.zip";
+    sha256 = "1b3ccd3197anya2bj3psxdrvrpfgiwva5zfv2xmyrl73nb2dvfr7";
+  };
+
+  numpyPath = "${python3.pkgs.numpy}/${python3.sitePackages}";
+in
+stdenv.mkDerivation rec {
+  pname = "blender";
+  version = "2.93.5";
+
+  # We use fetchurl here instead of fetchzip,
+  # so that source is available at the https://tarballs.nixos.org
+  src = fetchurl {
+    url = "https://download.blender.org/source/${pname}-${version}.tar.xz";
+    sha256 = "1fsw8w80h8k5w4zmy659bjlzqyn5i198hi1kbpzfrdn8psxg2bfj";
+  };
+
+  patches = lib.optionals stdenv.isDarwin [ ./darwin.patch ];
+
+  nativeBuildInputs = [
+    cmake makeWrapper python3.pkgs.wrapPython llvmPackages.llvm.dev
+  ]
+  ++ lib.optionals cudaSupport [ addOpenGLRunpath ];
+
+  buildInputs = [
+    alembic boost embree ffmpeg fftw freetype gettext glew
+    gmp ilmbase jemalloc libharu libjpeg libpng libsamplerate
+    libsndfile libtiff opencolorio openexr openimagedenoise
+    openimageio2 openjpeg potrace pugixml python3 tbb zlib
+    (opensubdiv.override { inherit cudaSupport; })
+  ]
+  ++ lib.optionals stdenv.isLinux [
+    libGL libGLU libX11 libXext libXi libXrender libXxf86vm
+    openal openxr-loader
+    # OpenVDB currently doesn't build on darwin
+    openvdb
+  ]
+  ++ lib.optionals stdenv.isDarwin [
+    llvmPackages.openmp Cocoa CoreGraphics ForceFeedback SDL
+    OpenAL OpenGL
+  ]
+  ++ lib.optionals jackaudioSupport [ libjack2 ]
+  ++ lib.optionals cudaSupport [ cudatoolkit ]
+  ++ lib.optionals colladaSupport [ opencollada ]
+  ++ lib.optionals spaceNavSupport [ libspnav ];
+
+  pythonPath = with python3.pkgs; [ numpy requests ];
+
+  postPatch = ''
+    # allow usage of dynamically linked embree
+    rm build_files/cmake/Modules/FindEmbree.cmake
+  ''
+  + lib.optionalString stdenv.isDarwin ''
+    : > build_files/cmake/platform/platform_apple_xcode.cmake
+    substituteInPlace source/creator/CMakeLists.txt \
+      --replace '${"$"}{LIBDIR}/python' ${python3} \
+      --replace '${"$"}{LIBDIR}/openmp' ${llvmPackages.openmp}
+    substituteInPlace build_files/cmake/platform/platform_apple.cmake \
+      --replace '${"$"}{LIBDIR}/python' ${python3} \
+      --replace '${"$"}{LIBDIR}/opencollada' ${opencollada} \
+      --replace '${"$"}{PYTHON_LIBPATH}/site-packages/numpy' ${numpyPath}/numpy
+  ''
+  + lib.optionalString stdenv.isLinux ''
+    substituteInPlace extern/clew/src/clew.c \
+      --replace '"libOpenCL.so"' '"${ocl-icd}/lib/libOpenCL.so"'
+  '';
+
+  cmakeFlags = [
+    "-DWITH_INSTALL_PORTABLE=OFF"
+    "-DWITH_SDL=OFF"
+    "-DWITH_PYTHON_INSTALL=OFF"
+    "-DPYTHON_INCLUDE_DIR=${python3}/include/${python3.libPrefix}"
+    "-DPYTHON_LIBPATH=${python3}/lib"
+    "-DPYTHON_LIBRARY=${python3.libPrefix}"
+    "-DPYTHON_NUMPY_INCLUDE_DIRS=${numpyPath}/numpy/core/include"
+    "-DPYTHON_NUMPY_PATH=${numpyPath}"
+    "-DPYTHON_VERSION=${python3.pythonVersion}"
+  ]
+  ++ lib.optionals stdenv.isDarwin [
+    "-DWITH_CYCLES_OSL=OFF" # requires LLVM
+    "-DWITH_OPENVDB=OFF" # OpenVDB currently doesn't build on darwin
+    "-DLIBDIR=/does-not-exist"
+  ]
+  # Clang doesn't support "-export-dynamic"
+  ++ lib.optionals stdenv.cc.isClang [ "-DPYTHON_LINKFLAGS=" ]
+  ++ lib.optionals jackaudioSupport [ "-DWITH_JACK=ON" ]
+  ++ lib.optionals cudaSupport [
+    "-DWITH_CYCLES_CUDA_BINARIES=ON"
+    "-DWITH_CYCLES_DEVICE_OPTIX=ON"
+    "-DOPTIX_ROOT_DIR=${optix}"
+  ];
+
+  # Since some dependencies are built with gcc 6, we need gcc 6's libstdc++
+  # in our RPATH. Sigh.
+  NIX_LDFLAGS = lib.optionalString cudaSupport "-rpath ${stdenv.cc.cc.lib}/lib";
+
+  blenderExecutable = placeholder "out" + (
+    if stdenv.isDarwin
+    then "/Applications/Blender.app/Contents/MacOS/Blender"
+    else "/bin/blender"
+  );
+
+  postInstall = lib.optionalString stdenv.isDarwin ''
+    mkdir $out/Applications
+    mv $out/Blender.app $out/Applications
+  '' + ''
+    buildPythonPath "$pythonPath"
+    wrapProgram $blenderExecutable \
+      --prefix PATH : $program_PATH \
+      --prefix PYTHONPATH : "$program_PYTHONPATH" \
+      --add-flags '--python-use-system-env'
+  '';
+
+  # Set RUNPATH so that libcuda and libnvrtc in /run/opengl-driver(-32)/lib
+  # can be found. See the explanation in libglvnd.
+  postFixup = lib.optionalString cudaSupport ''
+    for program in $out/bin/blender $out/bin/.blender-wrapped; do
+      isELF "$program" || continue
+      addOpenGLRunpath "$program"
+    done
+  '';
+
+  meta = with lib; {
+    description = "3D Creation/Animation/Publishing System";
+    homepage = "https://www.blender.org";
+    # They comment two licenses: GPLv2 and Blender License, but they say:
+    # "We've decided to cancel the BL offering for an indefinite period."
+    # OptiX, enabled with cudaSupport, is non-free.
+    license = with licenses; [ gpl2Plus ]
+      ++ lib.optionals cudaSupport [ unfree ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    maintainers = with maintainers; [ goibhniu veprbl ];
+  };
+}
diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index c9b4b94c7d99..6079df7727ef 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -4,11 +4,11 @@
 , glew, gmp, ilmbase, jemalloc, libharu, libjpeg, libpng
 , libsamplerate, libsndfile, libtiff, opencolorio, openexr
 , openimagedenoise, openimageio2, openjpeg, opensubdiv
-, potrace, pugixml, python3, tbb, zlib
+, potrace, pugixml, python3, tbb, zlib, zstd
 
 # Linux specific:
 , libGL, libGLU, libX11, libXext, libXi, libXrender, libXxf86vm
-, openxr-loader, openvdb, openal, ocl-icd
+, openxr-loader, openvdb, openal
 
 # Darwin specific:
 , Cocoa, CoreGraphics, ForceFeedback, llvmPackages, OpenAL, OpenGL, SDL
@@ -18,7 +18,7 @@
 , libjack2
 
 , cudaSupport ? config.cudaSupport or false
-, cudatoolkit, addOpenGLRunpath
+, cudatoolkit_11, addOpenGLRunpath
 
 , colladaSupport ? true
 , opencollada
@@ -28,24 +28,17 @@
 }:
 
 let
-  optix = fetchzip {
-    # As a reference check the URL against this package in the ArchLinux repo
-    # and against what OpenShadingLanguage has in its github workflows
-    url = "https://developer.download.nvidia.com/redist/optix/v7.0/OptiX-7.0.0-include.zip";
-    sha256 = "1b3ccd3197anya2bj3psxdrvrpfgiwva5zfv2xmyrl73nb2dvfr7";
-  };
-
   numpyPath = "${python3.pkgs.numpy}/${python3.sitePackages}";
 in
 stdenv.mkDerivation rec {
   pname = "blender";
-  version = "2.93.5";
+  version = "3.0.0";
 
   # We use fetchurl here instead of fetchzip,
   # so that source is available at the https://tarballs.nixos.org
   src = fetchurl {
     url = "https://download.blender.org/source/${pname}-${version}.tar.xz";
-    sha256 = "1fsw8w80h8k5w4zmy659bjlzqyn5i198hi1kbpzfrdn8psxg2bfj";
+    sha256 = "sha256-UPDzK834gloSulyNhTtubGstpl7wHoWOpZAKBszL8cs=";
   };
 
   patches = lib.optionals stdenv.isDarwin [ ./darwin.patch ];
@@ -59,7 +52,7 @@ stdenv.mkDerivation rec {
     alembic boost embree ffmpeg fftw freetype gettext glew
     gmp ilmbase jemalloc libharu libjpeg libpng libsamplerate
     libsndfile libtiff opencolorio openexr openimagedenoise
-    openimageio2 openjpeg potrace pugixml python3 tbb zlib
+    openimageio2 openjpeg potrace pugixml python3 tbb zlib zstd
     (opensubdiv.override { inherit cudaSupport; })
   ]
   ++ lib.optionals stdenv.isLinux [
@@ -73,7 +66,7 @@ stdenv.mkDerivation rec {
     OpenAL OpenGL
   ]
   ++ lib.optionals jackaudioSupport [ libjack2 ]
-  ++ lib.optionals cudaSupport [ cudatoolkit ]
+  ++ lib.optionals cudaSupport [ cudatoolkit_11 ]
   ++ lib.optionals colladaSupport [ opencollada ]
   ++ lib.optionals spaceNavSupport [ libspnav ];
 
@@ -92,10 +85,6 @@ stdenv.mkDerivation rec {
       --replace '${"$"}{LIBDIR}/python' ${python3} \
       --replace '${"$"}{LIBDIR}/opencollada' ${opencollada} \
       --replace '${"$"}{PYTHON_LIBPATH}/site-packages/numpy' ${numpyPath}/numpy
-  ''
-  + lib.optionalString stdenv.isLinux ''
-    substituteInPlace extern/clew/src/clew.c \
-      --replace '"libOpenCL.so"' '"${ocl-icd}/lib/libOpenCL.so"'
   '';
 
   cmakeFlags = [
@@ -117,11 +106,7 @@ stdenv.mkDerivation rec {
   # Clang doesn't support "-export-dynamic"
   ++ lib.optionals stdenv.cc.isClang [ "-DPYTHON_LINKFLAGS=" ]
   ++ lib.optionals jackaudioSupport [ "-DWITH_JACK=ON" ]
-  ++ lib.optionals cudaSupport [
-    "-DWITH_CYCLES_CUDA_BINARIES=ON"
-    "-DWITH_CYCLES_DEVICE_OPTIX=ON"
-    "-DOPTIX_ROOT_DIR=${optix}"
-  ];
+  ++ lib.optionals cudaSupport [ "-DWITH_CYCLES_CUDA_BINARIES=ON" ];
 
   # Since some dependencies are built with gcc 6, we need gcc 6's libstdc++
   # in our RPATH. Sigh.
@@ -158,7 +143,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.blender.org";
     # They comment two licenses: GPLv2 and Blender License, but they say:
     # "We've decided to cancel the BL offering for an indefinite period."
-    # OptiX, enabled with cudaSupport, is non-free.
+    # CUDA toolkit is unfree.
     license = with licenses; [ gpl2Plus ]
       ++ lib.optionals cudaSupport [ unfree ];
     platforms = [ "x86_64-linux" "x86_64-darwin" ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 25c934970239..1a8d598bc88e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24220,7 +24220,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics ForceFeedback OpenAL OpenGL;
   };
 
-  blender_2_93 = callPackage  ../applications/misc/blender {
+  blender_2_93 = callPackage  ../applications/misc/blender/2.93.nix {
     inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics ForceFeedback OpenAL OpenGL;
   };
 
