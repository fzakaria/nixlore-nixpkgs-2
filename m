From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blender: wrap in separate derivation, fixes #97250
Date: Mon, 07 Sep 2020 19:12:52 +0000
Message-ID: <97388.patch.289ca470cb52@nixpkgs.nixlore.dev>
In-Reply-To: <97388@nixpkgs.nixlore.dev>
References: <97388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97388/commits/289ca470cb5259ea2d78be0c3397de2af10d4f11
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- to make it possible to add additional python packages for plugins
- set other wrapper arguments
---
 pkgs/applications/misc/blender/default.nix | 278 +++++++++++----------
 1 file changed, 151 insertions(+), 127 deletions(-)

diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index 2190307fbb56..3fe01653a7bd 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -8,144 +8,168 @@
 , cudaSupport ? config.cudaSupport or false, cudatoolkit
 , colladaSupport ? true, opencollada
 , makeWrapper
+, runCommand
 , pugixml, SDL, Cocoa, CoreGraphics, ForceFeedback, OpenAL, OpenGL
+, pythonDeps ? ps: [] # To add additional Python packages for plugins, similar to python.withPackages
+, makeWrapperArgs ? []
 }:
 
 with lib;
 
-let python = python3Packages.python; in
+let
+  pythonPackages = python3Packages;
+  python = pythonPackages.python;
 
-stdenv.mkDerivation rec {
-  pname = "blender";
-  version = "2.83.5";
+  defaultPythonPackages = [
+    numpy
+  ];
 
-  src = fetchurl {
-    url = "https://download.blender.org/source/${pname}-${version}.tar.xz";
-    sha256 = "0xyawly00a59hfdb6b7va84k5fhcv2mxnzd77vs22bzi9y7sap43";
-  };
+  pythonPath = f: let
+    packages = f pythonPackages;
+  in pythonPackages.makePythonPath (defaultPythonPackages ++ packages);
 
-  patches = lib.optional stdenv.isDarwin ./darwin.patch;
+  unwrapped = stdenv.mkDerivation rec {
+    pname = "blender";
+    version = "2.83.5";
 
-  nativeBuildInputs = [ cmake ] ++ optional cudaSupport addOpenGLRunpath;
-  buildInputs =
-    [ boost ffmpeg_3 gettext glew ilmbase
-      freetype libjpeg libpng libsamplerate libsndfile libtiff
-      opencolorio openexr openimagedenoise openimageio2 openjpeg python zlib fftw jemalloc
-      alembic
-      (opensubdiv.override { inherit cudaSupport; })
-      tbb
-      makeWrapper
-    ]
-    ++ (if (!stdenv.isDarwin) then [
-      libXi libX11 libXext libXrender
-      libGLU libGL openal
-      libXxf86vm
-      # OpenVDB currently doesn't build on darwin
-      openvdb
-    ]
-    else [
-      pugixml SDL Cocoa CoreGraphics ForceFeedback OpenAL OpenGL
-    ])
-    ++ optional jackaudioSupport libjack2
-    ++ optional cudaSupport cudatoolkit
-    ++ optional colladaSupport opencollada;
-
-  postPatch =
-    if stdenv.isDarwin then ''
-      : > build_files/cmake/platform/platform_apple_xcode.cmake
-      substituteInPlace source/creator/CMakeLists.txt \
-        --replace '${"$"}{LIBDIR}/python' \
-                  '${python}'
-      substituteInPlace build_files/cmake/platform/platform_apple.cmake \
-        --replace 'set(PYTHON_VERSION 3.7)' \
-                  'set(PYTHON_VERSION ${python.pythonVersion})' \
-        --replace '${"$"}{PYTHON_VERSION}m' \
-                  '${"$"}{PYTHON_VERSION}' \
-        --replace '${"$"}{LIBDIR}/python' \
-                  '${python}' \
-        --replace '${"$"}{LIBDIR}/opencollada' \
-                  '${opencollada}' \
-        --replace '${"$"}{PYTHON_LIBPATH}/site-packages/numpy' \
-                  '${python3Packages.numpy}/${python.sitePackages}/numpy' \
-        --replace 'set(OPENJPEG_INCLUDE_DIRS ' \
-                  'set(OPENJPEG_INCLUDE_DIRS "'$(echo ${openjpeg.dev}/include/openjpeg-*)'") #' \
-        --replace 'set(OPENJPEG_LIBRARIES ' \
-                  'set(OPENJPEG_LIBRARIES "${openjpeg}/lib/libopenjp2.dylib") #' \
-        --replace 'set(OPENIMAGEIO ' \
-                  'set(OPENIMAGEIO "${openimageio2.out}") #' \
-        --replace 'set(OPENEXR_INCLUDE_DIRS ' \
-                  'set(OPENEXR_INCLUDE_DIRS "${openexr.dev}/include/OpenEXR") #'
-    '' else ''
-      substituteInPlace extern/clew/src/clew.c --replace '"libOpenCL.so"' '"${ocl-icd}/lib/libOpenCL.so"'
+    src = fetchurl {
+      url = "https://download.blender.org/source/${pname}-${version}.tar.xz";
+      sha256 = "0xyawly00a59hfdb6b7va84k5fhcv2mxnzd77vs22bzi9y7sap43";
+    };
+
+    patches = lib.optional stdenv.isDarwin ./darwin.patch;
+
+    nativeBuildInputs = [ cmake ] ++ optional cudaSupport addOpenGLRunpath;
+    buildInputs =
+      [ boost ffmpeg_3 gettext glew ilmbase
+        freetype libjpeg libpng libsamplerate libsndfile libtiff
+        opencolorio openexr openimagedenoise openimageio2 openjpeg python zlib fftw jemalloc
+        alembic
+        (opensubdiv.override { inherit cudaSupport; })
+        tbb
+      ]
+      ++ (if (!stdenv.isDarwin) then [
+        libXi libX11 libXext libXrender
+        libGLU libGL openal
+        libXxf86vm
+        # OpenVDB currently doesn't build on darwin
+        openvdb
+      ]
+      else [
+        pugixml SDL Cocoa CoreGraphics ForceFeedback OpenAL OpenGL
+      ])
+      ++ optional jackaudioSupport libjack2
+      ++ optional cudaSupport cudatoolkit
+      ++ optional colladaSupport opencollada;
+
+    postPatch =
+      if stdenv.isDarwin then ''
+        : > build_files/cmake/platform/platform_apple_xcode.cmake
+        substituteInPlace source/creator/CMakeLists.txt \
+          --replace '${"$"}{LIBDIR}/python' \
+                    '${python}'
+        substituteInPlace build_files/cmake/platform/platform_apple.cmake \
+          --replace 'set(PYTHON_VERSION 3.7)' \
+                    'set(PYTHON_VERSION ${python.pythonVersion})' \
+          --replace '${"$"}{PYTHON_VERSION}m' \
+                    '${"$"}{PYTHON_VERSION}' \
+          --replace '${"$"}{LIBDIR}/python' \
+                    '${python}' \
+          --replace '${"$"}{LIBDIR}/opencollada' \
+                    '${opencollada}' \
+          --replace '${"$"}{PYTHON_LIBPATH}/site-packages/numpy' \
+                    '${python3Packages.numpy}/${python.sitePackages}/numpy' \
+          --replace 'set(OPENJPEG_INCLUDE_DIRS ' \
+                    'set(OPENJPEG_INCLUDE_DIRS "'$(echo ${openjpeg.dev}/include/openjpeg-*)'") #' \
+          --replace 'set(OPENJPEG_LIBRARIES ' \
+                    'set(OPENJPEG_LIBRARIES "${openjpeg}/lib/libopenjp2.dylib") #' \
+          --replace 'set(OPENIMAGEIO ' \
+                    'set(OPENIMAGEIO "${openimageio2.out}") #' \
+          --replace 'set(OPENEXR_INCLUDE_DIRS ' \
+                    'set(OPENEXR_INCLUDE_DIRS "${openexr.dev}/include/OpenEXR") #'
+      '' else ''
+        substituteInPlace extern/clew/src/clew.c --replace '"libOpenCL.so"' '"${ocl-icd}/lib/libOpenCL.so"'
+      '';
+
+    cmakeFlags =
+      [
+        "-DWITH_ALEMBIC=ON"
+        "-DWITH_MOD_OCEANSIM=ON"
+        "-DWITH_CODEC_FFMPEG=ON"
+        "-DWITH_CODEC_SNDFILE=ON"
+        "-DWITH_INSTALL_PORTABLE=OFF"
+        "-DWITH_FFTW3=ON"
+        "-DWITH_SDL=OFF"
+        "-DWITH_OPENCOLORIO=ON"
+        "-DWITH_OPENSUBDIV=ON"
+        "-DPYTHON_LIBRARY=${python.libPrefix}"
+        "-DPYTHON_LIBPATH=${python}/lib"
+        "-DPYTHON_INCLUDE_DIR=${python}/include/${python.libPrefix}"
+        "-DPYTHON_VERSION=${python.pythonVersion}"
+        "-DWITH_PYTHON_INSTALL=OFF"
+        "-DWITH_PYTHON_INSTALL_NUMPY=OFF"
+        "-DPYTHON_NUMPY_PATH=${python3Packages.numpy}/${python.sitePackages}"
+        "-DWITH_OPENVDB=ON"
+        "-DWITH_TBB=ON"
+        "-DWITH_IMAGE_OPENJPEG=ON"
+        "-DWITH_OPENCOLLADA=${if colladaSupport then "ON" else "OFF"}"
+      ]
+      ++ optionals stdenv.isDarwin [
+        "-DWITH_CYCLES_OSL=OFF" # requires LLVM
+        "-DWITH_OPENVDB=OFF" # OpenVDB currently doesn't build on darwin
+
+        "-DLIBDIR=/does-not-exist"
+      ]
+      # Clang doesn't support "-export-dynamic"
+      ++ optional stdenv.cc.isClang "-DPYTHON_LINKFLAGS="
+      ++ optional jackaudioSupport "-DWITH_JACK=ON"
+      ++ optional cudaSupport "-DWITH_CYCLES_CUDA_BINARIES=ON";
+
+    NIX_CFLAGS_COMPILE = "-I${ilmbase.dev}/include/OpenEXR -I${python}/include/${python.libPrefix}";
+
+    # Since some dependencies are built with gcc 6, we need gcc 6's
+    # libstdc++ in our RPATH. Sigh.
+    NIX_LDFLAGS = optionalString cudaSupport "-rpath ${stdenv.cc.cc.lib}/lib";
+
+    enableParallelBuilding = true;
+
+    # Set RUNPATH so that libcuda and libnvrtc in /run/opengl-driver(-32)/lib can be
+    # found. See the explanation in libglvnd.
+    postFixup = optionalString cudaSupport ''
+      for program in $out/bin/blender; do
+        isELF "$program" || continue
+        addOpenGLRunpath "$program"
+      done
     '';
 
-  cmakeFlags =
-    [
-      "-DWITH_ALEMBIC=ON"
-      "-DWITH_MOD_OCEANSIM=ON"
-      "-DWITH_CODEC_FFMPEG=ON"
-      "-DWITH_CODEC_SNDFILE=ON"
-      "-DWITH_INSTALL_PORTABLE=OFF"
-      "-DWITH_FFTW3=ON"
-      "-DWITH_SDL=OFF"
-      "-DWITH_OPENCOLORIO=ON"
-      "-DWITH_OPENSUBDIV=ON"
-      "-DPYTHON_LIBRARY=${python.libPrefix}"
-      "-DPYTHON_LIBPATH=${python}/lib"
-      "-DPYTHON_INCLUDE_DIR=${python}/include/${python.libPrefix}"
-      "-DPYTHON_VERSION=${python.pythonVersion}"
-      "-DWITH_PYTHON_INSTALL=OFF"
-      "-DWITH_PYTHON_INSTALL_NUMPY=OFF"
-      "-DPYTHON_NUMPY_PATH=${python3Packages.numpy}/${python.sitePackages}"
-      "-DWITH_OPENVDB=ON"
-      "-DWITH_TBB=ON"
-      "-DWITH_IMAGE_OPENJPEG=ON"
-      "-DWITH_OPENCOLLADA=${if colladaSupport then "ON" else "OFF"}"
-    ]
-    ++ optionals stdenv.isDarwin [
-      "-DWITH_CYCLES_OSL=OFF" # requires LLVM
-      "-DWITH_OPENVDB=OFF" # OpenVDB currently doesn't build on darwin
-
-      "-DLIBDIR=/does-not-exist"
-    ]
-    # Clang doesn't support "-export-dynamic"
-    ++ optional stdenv.cc.isClang "-DPYTHON_LINKFLAGS="
-    ++ optional jackaudioSupport "-DWITH_JACK=ON"
-    ++ optional cudaSupport "-DWITH_CYCLES_CUDA_BINARIES=ON";
-
-  NIX_CFLAGS_COMPILE = "-I${ilmbase.dev}/include/OpenEXR -I${python}/include/${python.libPrefix}";
-
-  # Since some dependencies are built with gcc 6, we need gcc 6's
-  # libstdc++ in our RPATH. Sigh.
-  NIX_LDFLAGS = optionalString cudaSupport "-rpath ${stdenv.cc.cc.lib}/lib";
-
-  enableParallelBuilding = true;
-
-  blenderExecutable =
-    placeholder "out" + (if stdenv.isDarwin then "/Blender.app/Contents/MacOS/Blender" else "/bin/blender");
-  # --python-expr is used to workaround https://developer.blender.org/T74304
-  postInstall = ''
-    wrapProgram $blenderExecutable \
-      --prefix PYTHONPATH : ${python3Packages.numpy}/${python.sitePackages} \
-      --add-flags '--python-use-system-env'
-  '';
+    meta = with stdenv.lib; {
+      description = "3D Creation/Animation/Publishing System";
+      homepage = "https://www.blender.org";
+      # They comment two licenses: GPLv2 and Blender License, but they
+      # say: "We've decided to cancel the BL offering for an indefinite period."
+      license = licenses.gpl2Plus;
+      platforms = [ "x86_64-linux" "x86_64-darwin" ];
+      maintainers = with maintainers; [ goibhniu veprbl ];
+    };
+  };
+
+  wrapped = let
+    blenderExecutable = (if stdenv.isDarwin then "Blender.app/Contents/MacOS/Blender" else "bin/blender");
+  in runCommand unwrapped.name {
+    nativeBuildInputs = [
+      makeWrapper
+    ];
+    passthru = {
+      inherit unwrapped;
+      inherit (unwrapped) meta;
+    };
 
-  # Set RUNPATH so that libcuda and libnvrtc in /run/opengl-driver(-32)/lib can be
-  # found. See the explanation in libglvnd.
-  postFixup = optionalString cudaSupport ''
-    for program in $out/bin/blender $out/bin/.blender-wrapped; do
-      isELF "$program" || continue
-      addOpenGLRunpath "$program"
-    done
+  } # --python-expr is used to workaround https://developer.blender.org/T74304
+  ''
+    makeWrapper "${unwrapped}/${blenderExecutable}" "$out/${blenderExecutable}" \
+      --add-flags '--python-use-system-env' \
+      --prefix PYTHONPATH ":" "''${pythonPath}" \
+      ${stdenv.lib.concatStringsSep " " makeWrapperArgs}
   '';
 
-  meta = with stdenv.lib; {
-    description = "3D Creation/Animation/Publishing System";
-    homepage = "https://www.blender.org";
-    # They comment two licenses: GPLv2 and Blender License, but they
-    # say: "We've decided to cancel the BL offering for an indefinite period."
-    license = licenses.gpl2Plus;
-    platforms = [ "x86_64-linux" "x86_64-darwin" ];
-    maintainers = with maintainers; [ goibhniu veprbl ];
-  };
-}
+in wrapped
\ No newline at end of file
