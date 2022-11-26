From: "DavidCrompton1192@gmail.com" <DavidCrompton1192@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Initial Implementation (deflaked)
Date: Sat, 26 Nov 2022 06:04:03 +0000
Message-ID: <202981.patch.d73f5a0daffc@nixpkgs.nixlore.dev>
In-Reply-To: <202981@nixpkgs.nixlore.dev>
References: <202981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202981/commits/d73f5a0daffc694ebba920d323f2287de4bd5a9a
X-GitHub-Login: CyborgPotato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/blender/#default.nix#  | 174 ++++++++++++++++++
 pkgs/applications/misc/blender/.#default.nix  |   1 +
 pkgs/applications/misc/meshroom/default.nix   |  69 +++++++
 .../libraries/apriltag/default.nix            |  27 +++
 .../libraries/coin-clp/default.nix            |  29 +++
 .../libraries/coin-osi/default.nix            |  25 +++
 .../libraries/coin-utils/default.nix          |  18 ++
 pkgs/development/libraries/opengv/default.nix |  22 +++
 .../libraries/qmlalembic/default.nix          |  36 ++++
 .../libraries/qtalicevision/default.nix       |  51 +++++
 pkgs/development/libraries/qtoiio/default.nix |  34 ++++
 .../libraries/uncertaintyte/default.nix       |  34 ++++
 pkgs/tools/graphics/alicevision/default.nix   |  89 +++++++++
 pkgs/tools/graphics/popsift/default.nix       |  27 +++
 pkgs/top-level/all-packages.nix               |  24 +++
 pkgs/top-level/qt5-packages.nix               |   6 +
 16 files changed, 666 insertions(+)
 create mode 100644 pkgs/applications/misc/blender/#default.nix#
 create mode 120000 pkgs/applications/misc/blender/.#default.nix
 create mode 100644 pkgs/applications/misc/meshroom/default.nix
 create mode 100644 pkgs/development/libraries/apriltag/default.nix
 create mode 100644 pkgs/development/libraries/coin-clp/default.nix
 create mode 100644 pkgs/development/libraries/coin-osi/default.nix
 create mode 100644 pkgs/development/libraries/coin-utils/default.nix
 create mode 100644 pkgs/development/libraries/opengv/default.nix
 create mode 100644 pkgs/development/libraries/qmlalembic/default.nix
 create mode 100644 pkgs/development/libraries/qtalicevision/default.nix
 create mode 100644 pkgs/development/libraries/qtoiio/default.nix
 create mode 100644 pkgs/development/libraries/uncertaintyte/default.nix
 create mode 100644 pkgs/tools/graphics/alicevision/default.nix
 create mode 100644 pkgs/tools/graphics/popsift/default.nix

diff --git a/pkgs/applications/misc/blender/#default.nix# b/pkgs/applications/misc/blender/#default.nix#
new file mode 100644
index 000000000000..1d617718ff90
--- /dev/null
+++ b/pkgs/applications/misc/blender/#default.nix#
@@ -0,0 +1,174 @@
+{ config, stdenv, lib, fetchurl, fetchzip, boost, cmake, ffmpeg, gettext, glew
+, ilmbase, libXi, libX11, libXext, libXrender
+, libjpeg, libpng, libsamplerate, libsndfile
+, libtiff, libGLU, libGL, openal, opencolorio, openexr, openimagedenoise, openimageio2, openjpeg, python310Packages
+, openvdb, libXxf86vm, tbb, alembic
+, zlib, zstd, fftw, opensubdiv, freetype, jemalloc, ocl-icd, addOpenGLRunpath
+, jackaudioSupport ? false, libjack2
+, cudaSupport ? config.cudaSupport or false, cudaPackages ? {}
+, hipSupport ? false, hip # comes with a significantly larger closure size
+, colladaSupport ? true, opencollada
+, spaceNavSupport ? stdenv.isLinux, libspnav
+, makeWrapper
+, pugixml, llvmPackages, SDL, Cocoa, CoreGraphics, ForceFeedback, OpenAL, OpenGL
+, potrace
+, openxr-loader
+, embree, gmp, libharu
+}:
+
+with lib;
+let
+  python = python310Packages.python;
+  optix = fetchzip {
+    # url taken from the archlinux blender PKGBUILD
+    url = "https://developer.download.nvidia.com/redist/optix/v7.3/OptiX-7.3.0-Include.zip";
+    sha256 = "0max1j4822mchj0xpz9lqzh91zkmvsn4py0r174cvqfz8z8ykjk8";
+  };
+
+in
+stdenv.mkDerivation rec {
+  pname = "blender";
+  version = "3.3.1";
+
+  src = fetchurl {
+    url = "https://download.blender.org/source/${pname}-${version}.tar.xz";
+    hash = "sha256-KtpI8L+KDKgCuYfXV0UgEuH48krPTSNFOwnC1ZURjMo=";
+  };
+
+  patches = lib.optional stdenv.isDarwin ./darwin.patch;
+
+  nativeBuildInputs = [ cmake makeWrapper python310Packages.wrapPython llvmPackages.llvm.dev ]
+    ++ optionals cudaSupport [ addOpenGLRunpath ];
+  buildInputs =
+    [ boost ffmpeg gettext glew ilmbase
+      freetype libjpeg libpng libsamplerate libsndfile libtiff
+      opencolorio openexr openimagedenoise openimageio2 openjpeg python zlib zstd fftw jemalloc
+      alembic
+      (opensubdiv.override { inherit cudaSupport; })
+      tbb
+      embree
+      gmp
+      pugixml
+      potrace
+      libharu
+    ]
+    ++ (if (!stdenv.isDarwin) then [
+      libXi libX11 libXext libXrender
+      libGLU libGL openal
+      libXxf86vm
+      openxr-loader
+      # OpenVDB currently doesn't build on darwin
+      openvdb
+    ]
+    else [
+      llvmPackages.openmp SDL Cocoa CoreGraphics ForceFeedback OpenAL OpenGL
+    ])
+    ++ optional jackaudioSupport libjack2
+    ++ optional cudaSupport cudaPackages.cudatoolkit
+    ++ optional colladaSupport opencollada
+    ++ optional spaceNavSupport libspnav;
+  pythonPath = with python310Packages; [ numpy requests ];
+
+  postPatch = ''
+    # allow usage of dynamically linked embree
+    rm build_files/cmake/Modules/FindEmbree.cmake
+  '' +
+    (if stdenv.isDarwin then ''
+      : > build_files/cmake/platform/platform_apple_xcode.cmake
+      substituteInPlace source/creator/CMakeLists.txt \
+        --replace '${"$"}{LIBDIR}/python' \
+                  '${python}'
+      substituteInPlace build_files/cmake/platform/platform_apple.cmake \
+        --replace '${"$"}{LIBDIR}/python' \
+                  '${python}' \
+        --replace '${"$"}{LIBDIR}/opencollada' \
+                  '${opencollada}' \
+        --replace '${"$"}{PYTHON_LIBPATH}/site-packages/numpy' \
+                  '${python310Packages.numpy}/${python.sitePackages}/numpy'
+    '' else ''
+      substituteInPlace extern/clew/src/clew.c --replace '"libOpenCL.so"' '"${ocl-icd}/lib/libOpenCL.so"'
+    '') +
+    (if hipSupport then ''
+      substituteInPlace extern/hipew/src/hipew.c --replace '"/opt/rocm/hip/lib/libamdhip64.so"' '"${hip}/lib/libamdhip64.so"'
+      substituteInPlace extern/hipew/src/hipew.c --replace '"opt/rocm/hip/bin"' '"${hip}/bin"'
+    '' else "");
+
+  cmakeFlags =
+    [
+      "-DWITH_ALEMBIC=ON"
+      "-DWITH_MOD_OCEANSIM=ON"
+      "-DWITH_CODEC_FFMPEG=ON"
+      "-DWITH_CODEC_SNDFILE=ON"
+      "-DWITH_INSTALL_PORTABLE=OFF"
+      "-DWITH_FFTW3=ON"
+      "-DWITH_SDL=OFF"
+      "-DWITH_OPENCOLORIO=ON"
+      "-DWITH_OPENSUBDIV=ON"
+      "-DPYTHON_LIBRARY=${python.libPrefix}"
+      "-DPYTHON_LIBPATH=${python}/lib"
+      "-DPYTHON_INCLUDE_DIR=${python}/include/${python.libPrefix}"
+      "-DPYTHON_VERSION=${python.pythonVersion}"
+      "-DWITH_PYTHON_INSTALL=OFF"
+      "-DWITH_PYTHON_INSTALL_NUMPY=OFF"
+      "-DPYTHON_NUMPY_PATH=${python310Packages.numpy}/${python.sitePackages}"
+      "-DPYTHON_NUMPY_INCLUDE_DIRS=${python310Packages.numpy}/${python.sitePackages}/numpy/core/include"
+      "-DWITH_PYTHON_INSTALL_REQUESTS=OFF"
+      "-DWITH_OPENVDB=ON"
+      "-DWITH_TBB=ON"
+      "-DWITH_IMAGE_OPENJPEG=ON"
+      "-DWITH_OPENCOLLADA=${if colladaSupport then "ON" else "OFF"}"
+    ]
+    ++ optionals stdenv.isDarwin [
+      "-DWITH_CYCLES_OSL=OFF" # requires LLVM
+      "-DWITH_OPENVDB=OFF" # OpenVDB currently doesn't build on darwin
+
+      "-DLIBDIR=/does-not-exist"
+    ]
+    # Clang doesn't support "-export-dynamic"
+    ++ optional stdenv.cc.isClang "-DPYTHON_LINKFLAGS="
+    ++ optional jackaudioSupport "-DWITH_JACK=ON"
+    ++ optionals cudaSupport [
+      "-DWITH_CYCLES_CUDA_BINARIES=ON"
+      "-DWITH_CYCLES_DEVICE_OPTIX=ON"
+      "-DOPTIX_ROOT_DIR=${optix}"
+    ];
+
+  NIX_CFLAGS_COMPILE = "-I${ilmbase.dev}/include/OpenEXR -I${python}/include/${python.libPrefix}";
+
+  # Since some dependencies are built with gcc 6, we need gcc 6's
+  # libstdc++ in our RPATH. Sigh.
+  NIX_LDFLAGS = optionalString cudaSupport "-rpath ${stdenv.cc.cc.lib}/lib";
+
+  blenderExecutable =
+    placeholder "out" + (if stdenv.isDarwin then "/Applications/Blender.app/Contents/MacOS/Blender" else "/bin/blender");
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
+  # Set RUNPATH so that libcuda and libnvrtc in /run/opengl-driver(-32)/lib can be
+  # found. See the explanation in libglvnd.
+  postFixup = optionalString cudaSupport ''
+    for program in $out/bin/blender $out/bin/.blender-wrapped; do
+      isELF "$program" || continue
+      addOpenGLRunpath "$program"
+    done
+  '';
+
+  meta = with lib; {
+    description = "3D Creation/Animation/Publishing System";
+    homepage = "https://www.blender.org";
+    # They comment two licenses: GPLv2 and Blender License, but they
+    # say: "We've decided to cancel the BL offering for an indefinite period."
+    # OptiX, enabled with cudaSupport, is non-free.
+    license = with licenses; [ gpl2Plus ] ++ optional cudaSupport unfree;
+    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    maintainers = with maintainers; [ goibhniu veprbl ];
+  };
+}
diff --git a/pkgs/applications/misc/blender/.#default.nix b/pkgs/applications/misc/blender/.#default.nix
new file mode 120000
index 000000000000..f9e263b6d5bf
--- /dev/null
+++ b/pkgs/applications/misc/blender/.#default.nix
@@ -0,0 +1 @@
+universe@universedesktop.328723:1669159022
\ No newline at end of file
diff --git a/pkgs/applications/misc/meshroom/default.nix b/pkgs/applications/misc/meshroom/default.nix
new file mode 100644
index 000000000000..ff91f542f154
--- /dev/null
+++ b/pkgs/applications/misc/meshroom/default.nix
@@ -0,0 +1,69 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchurl
+, python
+, alicevision
+, qt5
+, libsForQt5
+}: let
+  pyside2_3d = python.pkgs.pyside2.overrideAttrs (self: super: {
+    buildInputs = super.buildInputs ++ (with qt5; [
+      qt3d
+    ]);
+  });
+  pyenv = python.withPackages (p: with p; [
+    pyside2_3d
+    psutil
+    markdown
+    requests
+  ]);
+  voctree = fetchurl {
+    url = "https://gitlab.com/alicevision/trainedVocabularyTreeData/raw/master/vlfeat_K80L3.SIFT.tree";
+    sha256 = "SuecIXD7tUoAGV+GbytCE+orS8MD9FG2s2Bwmh0ZTLg=";
+  };
+in stdenv.mkDerivation rec {
+  pname = "meshroom";
+  version = "2022.11.15";
+  src = fetchFromGitHub {
+    owner = "alicevision";
+    repo = pname;
+    rev = "8e9128be8d58f2caf55ad9bc9a41e86798dfd5eb";
+    sha256 = "IDoP0JnSI7zz/GSMQZCTQGw5Qg0qr7zMdDqwZJ7OE18=";
+  };
+  nativeBuildInputs = [
+    qt5.wrapQtAppsHook
+  ];
+  dontConfigure = true;
+  dontBuild = true;
+  installPhase = ''
+          mkdir -p $out/{bin,lib}
+          cp -r $src/meshroom $out/lib/
+        '';
+  dontWrapQtApps = true;
+  postFixup = ''
+          qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+          makeQtWrapper ${pyenv}/bin/python3 $out/bin/meshroom \
+                      --prefix PYTHONPATH : $out/lib/ \
+                      --prefix PATH : ${alicevision}/bin/ \
+                      --prefix ALICEVISION_SENSOR_DB : ${alicevision}/share/aliceVision/cameraSensors.db \
+                      --prefix ALICEVISION_VOCTREE : ${voctree} \
+                      --prefix ALICEVISION_ROOT : ${alicevision} \
+                      --add-flags $out/lib/meshroom/ui
+        '';
+  buildInputs = (with qt5; [
+    qt3d
+    qtcharts
+  ]) ++ (with libsForQt5; [ 
+    qmlalembic
+    qtoiio
+    qtalicevision
+  ]);
+  meta = with lib; {
+    description = "";
+    homepage = "";
+    license = with licenses; [ mpl20 mit ];
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ davidcromp ];
+  };
+}
diff --git a/pkgs/development/libraries/apriltag/default.nix b/pkgs/development/libraries/apriltag/default.nix
new file mode 100644
index 000000000000..23abb8c0e1a8
--- /dev/null
+++ b/pkgs/development/libraries/apriltag/default.nix
@@ -0,0 +1,27 @@
+{ stdenv
+, fetchFromGitHub
+, cmake
+, ninja
+}:
+
+stdenv.mkDerivation rec {
+  pname = "apriltag";
+  version = "3.2.0";
+  src = fetchFromGitHub {
+    owner = "AprilRobotics";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "pJFTzWX8zLzcDfPCg8v44fwlxEMVeRylcggFk7B5m7g=";
+  };
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+  postInstall = ''
+    mv $out/share/*/cmake/* $out/share/*/
+    rmdir $out/share/*/cmake
+    mkdir -p $out/lib/cmake
+    mv $out/share/* $out/lib/cmake
+    rm -rf $out/share
+  '';
+}
diff --git a/pkgs/development/libraries/coin-clp/default.nix b/pkgs/development/libraries/coin-clp/default.nix
new file mode 100644
index 000000000000..7ccf8f350dae
--- /dev/null
+++ b/pkgs/development/libraries/coin-clp/default.nix
@@ -0,0 +1,29 @@
+{ stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, libtool
+, coin-utils
+, coin-osi
+}:
+
+stdenv.mkDerivation rec {
+  pname = "coin-clp";
+  version = "1.17.7";
+  src = fetchFromGitHub {
+    owner = "alicevision";
+    repo = "clp";
+    rev = "4da587acebc65343faafea8a134c9f251efab5b9";
+    deepClone = true;
+    sha256 = "txkbKGVJCH4kJR8sESPZihch8gyyzWUeYfuTANgZjHY=";
+  };
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    libtool
+  ];
+  buildInputs = [
+    coin-utils
+    coin-osi
+  ];
+}
diff --git a/pkgs/development/libraries/coin-osi/default.nix b/pkgs/development/libraries/coin-osi/default.nix
new file mode 100644
index 000000000000..396ca4fbbb28
--- /dev/null
+++ b/pkgs/development/libraries/coin-osi/default.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, coin-utils
+}:
+
+stdenv.mkDerivation rec {
+  pname = "coin-osi";
+  version = "0.108.7";
+  src = fetchFromGitHub {
+    owner = "alicevision";
+    repo = "osi";
+    rev = "52bafbabf8d29bcfd57818f0dd50ee226e01db7f";
+    deepClone = true;
+    sha256 = "V29t8oPk0u7UFyMu76U4B8YhxLh85PdHj4QDOHXFlm0=";
+  };
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [
+    coin-utils
+  ];
+}
diff --git a/pkgs/development/libraries/coin-utils/default.nix b/pkgs/development/libraries/coin-utils/default.nix
new file mode 100644
index 000000000000..095935929900
--- /dev/null
+++ b/pkgs/development/libraries/coin-utils/default.nix
@@ -0,0 +1,18 @@
+{ stdenv
+, fetchFromGitHub
+, cmake
+}:
+stdenv.mkDerivation rec {
+  pname = "coin-utils";
+  version = "2.11.6";
+  src = fetchFromGitHub {
+    owner = "alicevision";
+    repo = "CoinUtils";
+    rev = "b29532e31471d26dddee99095da3340e80e8c60c";
+    deepClone = true;
+    sha256 = "hJtWLNf8QWCBn7td8GtZpIejMrxiWy/L/TVFQKHAotg=";
+  };
+  nativeBuildInputs = [
+    cmake
+  ];
+}
diff --git a/pkgs/development/libraries/opengv/default.nix b/pkgs/development/libraries/opengv/default.nix
new file mode 100644
index 000000000000..119edf76c1b3
--- /dev/null
+++ b/pkgs/development/libraries/opengv/default.nix
@@ -0,0 +1,22 @@
+{ stdenv
+, fetchFromGitHub
+, cmake
+, eigen
+}:
+
+stdenv.mkDerivation rec {
+  pname = "opengv";
+  version = "2020-08-06";
+  src = fetchFromGitHub {
+    owner = "laurentkneip";
+    repo = "opengv";
+    rev = "91f4b19c73450833a40e463ad3648aae80b3a7f3";
+    sha256 = "LfnylJ9NCHlqjT76Tgku4NwxULJ+WDAcJQ2lDKGWSI4=";
+  };
+  nativeBuildInputs = [
+    cmake
+  ];
+  buildInputs = [
+    eigen
+  ];
+}
diff --git a/pkgs/development/libraries/qmlalembic/default.nix b/pkgs/development/libraries/qmlalembic/default.nix
new file mode 100644
index 000000000000..e61db97fdce5
--- /dev/null
+++ b/pkgs/development/libraries/qmlalembic/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, mkDerivation
+, fetchFromGitHub
+, cmake
+, qtbase
+, qtdeclarative
+, qt3d
+, ilmbase
+, alembic
+}:
+
+mkDerivation rec {
+  pname = "qmlAlembic";
+  version = "2022.09.08";
+  src = fetchFromGitHub {
+    owner = "alicevision";
+    repo = "qmlAlembic";
+    rev = "896c52d88a9ef46b0d07eb42d11c631eda18d18c";
+    sha256 = "cEqnZQsm6VwucYk6qD/mqXE7bsZz+KQwrTflvzslV50=";
+  };
+  dontWrapQtApps = true;
+  nativeBuildInputs = [
+    cmake
+  ];
+  buildInputs = [
+    qtdeclarative
+    qt3d
+    ilmbase
+    alembic
+  ];
+  postInstall = ''
+    mkdir -p $out/${qtbase.qtQmlPrefix}
+    mv $out/qml/* $out/${qtbase.qtQmlPrefix}
+    rmdir $out/qml
+  '';
+}
diff --git a/pkgs/development/libraries/qtalicevision/default.nix b/pkgs/development/libraries/qtalicevision/default.nix
new file mode 100644
index 000000000000..83549230cf94
--- /dev/null
+++ b/pkgs/development/libraries/qtalicevision/default.nix
@@ -0,0 +1,51 @@
+{ mkDerivation
+, fetchFromGitHub
+, cmake
+, qtbase
+, qtdeclarative
+, qtcharts
+, boost
+, coin-utils
+, coin-clp
+, coin-osi
+, popsift
+, alembic
+, openimageio2
+, ceres-solver
+, opengv
+, alicevision
+}:
+
+mkDerivation rec {
+  pname = "QtAliceVision";
+  version = "2022.06.03";
+  src = fetchFromGitHub {
+    owner = "alicevision";
+    repo = "QtAliceVision";
+    rev = "104d35444a29380c88d550d6b8065d4f855242f0";
+    sha256 = "q6Vn6afMmCLqEgRplTW5mAFoX8AFIx0V8LAl45yc/Ho=";
+  };
+  dontWrapQtApps = true;
+  nativeBuildInputs = [
+    cmake
+  ];
+  buildInputs = [
+    qtdeclarative
+    qtcharts
+    boost
+    coin-utils
+    coin-clp
+    coin-osi
+    popsift
+    alembic
+    openimageio2
+    ceres-solver
+    opengv
+    alicevision
+  ];
+  postInstall = ''
+    mkdir -p $out/${qtbase.qtQmlPrefix}
+    mv $out/qml/* $out/${qtbase.qtQmlPrefix}
+    rmdir $out/qml
+  '';
+}
diff --git a/pkgs/development/libraries/qtoiio/default.nix b/pkgs/development/libraries/qtoiio/default.nix
new file mode 100644
index 000000000000..c823e079de01
--- /dev/null
+++ b/pkgs/development/libraries/qtoiio/default.nix
@@ -0,0 +1,34 @@
+{ mkDerivation
+, fetchFromGitHub
+, cmake
+, qtbase
+, qtdeclarative
+, qt3d
+, openimageio2
+}:
+
+mkDerivation rec {
+  pname = "QtOIIO";
+  version = "2022.10.31";
+  src = fetchFromGitHub {
+    owner = "alicevision";
+    repo = "QtOIIO";
+    rev = "a41dae9c2688277b600e73376146eb26afc671f5";
+    sha256 = "/422K75v51aKfGV2DSs/+jekbwyJyNStVyjU2CwmncA=";
+  };
+  dontWrapQtApps = true;
+  nativeBuildInputs = [
+    cmake
+  ];
+  buildInputs = [
+    qtdeclarative
+    qt3d
+    openimageio2
+  ];
+  postInstall = ''
+    mkdir -p $out/${qtbase.qtQmlPrefix}
+    mv $out/qml/* $out/${qtbase.qtQmlPrefix}
+    mv $out/imageformats $out/lib
+    rmdir $out/qml
+  '';
+}
diff --git a/pkgs/development/libraries/uncertaintyte/default.nix b/pkgs/development/libraries/uncertaintyte/default.nix
new file mode 100644
index 000000000000..077c773cceaf
--- /dev/null
+++ b/pkgs/development/libraries/uncertaintyte/default.nix
@@ -0,0 +1,34 @@
+{ stdenv
+, fetchFromGitHub
+, cmake
+, gflags
+, eigen
+, blas
+, lapack
+, ceres-solver
+, cudatoolkit
+, magma
+}:
+
+stdenv.mkDerivation rec {
+  pname = "uncertaintyte";
+  version = "2018-03-06";
+  src = fetchFromGitHub {
+    owner = "alicevision";
+    repo = "uncertaintyte";
+    rev = "d995765f7bb105214ceef974e0a795213479f74c";
+    sha256 = "otYwhBWN5KuXUAbLPYd1P5SIy3Bwu2QglA3HWl+HjPM=";
+  };
+  nativeBuildInputs = [
+    cmake
+  ];
+  buildInputs = [
+    gflags
+    eigen
+    blas
+    lapack
+    ceres-solver
+    cudatoolkit
+    magma
+  ];
+}
diff --git a/pkgs/tools/graphics/alicevision/default.nix b/pkgs/tools/graphics/alicevision/default.nix
new file mode 100644
index 000000000000..60354463f40d
--- /dev/null
+++ b/pkgs/tools/graphics/alicevision/default.nix
@@ -0,0 +1,89 @@
+{ lib
+, config
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, icu
+, boost
+, llvmPackages
+, ceres-solver
+, openexr
+, opencv
+, flann
+, eigen
+, openimageio2
+, geogram
+, doxygen
+, coin-utils
+, coin-clp
+, coin-osi
+, assimp
+, tbb
+, metis
+, opengv
+, pcl
+## Need to combine all outputs/library files into dev
+## for alembic
+, alembic
+, apriltag
+, popsift
+, cudaSupport ? config.cudaSupport or false, cudatoolkit
+, python3
+, wget
+}:
+
+stdenv.mkDerivation rec {
+  pname = "alicevision";
+  version = "2022-10-15";
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "672fb43cea53bbf07b262f0e3ee618c62aec2f9b";
+    deepClone = true;
+    fetchSubmodules = true;
+    sha256 = "DDvHpqSIt6fbH1tufP21iVxtJl6CNE1ppZ2KMDn4t8c=";
+  };
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [
+    icu
+    boost
+    llvmPackages.openmp
+    ceres-solver
+    openexr
+    ## OpenCV Sift is unfree, and
+    ## if using unfree, use CUDA based SIFT
+    ## Maybe I'll add the option soon
+    ## though it's a commerical license
+    ## for research purposes only
+    opencv
+    flann
+    eigen
+    openimageio2
+    geogram
+    doxygen
+    coin-utils
+    coin-clp
+    coin-osi
+    assimp
+    alembic
+    apriltag
+    tbb
+    metis
+    opengv
+  ] ++ lib.optional cudaSupport [
+    cudatoolkit
+    popsift
+  ];
+  hardeningDisable = [
+    "all"
+  ];
+  EIGEN_ROOT_DIR = "${eigen}/";
+  cmakeFlags = [
+    "-DALICEVISION_USE_OPENCV=ON"
+    "-DALICEVISION_USE_CUDA=${if cudaSupport then "ON" else "OFF"}"
+  ];
+}
diff --git a/pkgs/tools/graphics/popsift/default.nix b/pkgs/tools/graphics/popsift/default.nix
new file mode 100644
index 000000000000..376967a7f97f
--- /dev/null
+++ b/pkgs/tools/graphics/popsift/default.nix
@@ -0,0 +1,27 @@
+{ stdenv
+, fetchFromGitHub
+, cmake
+, boost
+, cudatoolkit
+, libdevil
+}:
+
+stdenv.mkDerivation rec {
+  pname = "popsift";
+  version = "0.9.x";
+  src = fetchFromGitHub {
+    owner = "alicevision";
+    repo = pname;
+    rev = "4c22d41579c17d7326938929c00c54cfa01a4592";
+    sha256 = "X9yLCMWKXRYdxzV1dsgswjgfaB+29judbIAlDYX+G3c=";
+  };
+  nativeBuildInputs = [
+    cmake
+  ];
+  buildInputs = [
+    boost
+    # Needed, POPSIFT is Unfree
+    cudatoolkit
+    libdevil
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a0e20576e73..1c93025068e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -260,6 +260,10 @@ with pkgs;
 
   aeskeyfind = callPackage ../tools/security/aeskeyfind { };
 
+  alicevision = callPackage ../tools/graphics/alicevision {
+    pcl = pcl.override { vtk = vtkWithQt5; };
+  };
+  
   asn = callPackage ../applications/networking/asn { };
 
   asnmap = callPackage ../tools/security/asnmap { };
@@ -1567,6 +1571,10 @@ with pkgs;
 
   mbidled = callPackage ../tools/networking/mbidled { };
 
+  meshroom = callPackage ../applications/misc/meshroom {
+    python = python3;
+  };
+  
   metapixel = callPackage ../tools/graphics/metapixel { };
 
   midimonster = callPackage ../tools/audio/midimonster { };
@@ -19236,6 +19244,8 @@ with pkgs;
     autoreconfHook = buildPackages.autoreconfHook269;
   };
 
+  apriltag = callPackage ../development/libraries/apriltag { };
+  
   aprutil = callPackage ../development/libraries/apr-util { };
 
   aravis = callPackage ../development/libraries/aravis { };
@@ -19582,6 +19592,12 @@ with pkgs;
 
   soxt = callPackage ../development/libraries/soxt { };
 
+  coin-utils = callPackage ../development/libraries/coin-utils { };
+
+  coin-osi = callPackage ../development/libraries/coin-osi { };
+
+  coin-clp = callPackage ../development/libraries/coin-clp { };
+
   CoinMP = callPackage ../development/libraries/CoinMP { };
 
   coinlive = callPackage ../tools/misc/coinlive {
@@ -20112,6 +20128,8 @@ with pkgs;
 
   geographiclib = callPackage ../development/libraries/geographiclib { };
 
+  geogram = callPackage ../development/libraries/geogram { };
+  
   geoip = callPackage ../development/libraries/geoip { };
 
   geoipjava = callPackage ../development/libraries/java/geoipjava { };
@@ -22911,6 +22929,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Cocoa IOKit Kernel;
   };
 
+  opengv = callPackage ../development/libraries/opengv { };
+  
   openh264 = callPackage ../development/libraries/openh264 { };
 
   openjpeg = callPackage ../development/libraries/openjpeg { };
@@ -23077,6 +23097,8 @@ with pkgs;
     utils = true;
   };
 
+  popsift = callPackage ../tools/graphics/popsift { };
+  
   popt = callPackage ../development/libraries/popt { };
 
   portaudio = callPackage ../development/libraries/portaudio {
@@ -23949,6 +23971,8 @@ with pkgs;
 
   umockdev = callPackage ../development/libraries/umockdev { };
 
+  uncertaintyte = callPackage ../development/libraries/uncertaintyte { };
+  
   unconvert = callPackage ../development/tools/unconvert { };
 
   uncover = callPackage ../tools/security/uncover { };
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 567795e68f70..6a138ce16a57 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -184,6 +184,8 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
 
   qjson = callPackage ../development/libraries/qjson { };
 
+  qmlalembic = callPackage ../development/libraries/qmlalembic { };
+  
   qmltermwidget = callPackage ../development/libraries/qmltermwidget {
     inherit (pkgs.darwin.apple_sdk.libs) utmp;
   };
@@ -196,6 +198,8 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
 
   qt5ct = callPackage ../tools/misc/qt5ct { };
 
+  qtalicevision = callPackage ../development/libraries/qtalicevision { };
+  
   qtdbusextended = callPackage ../development/libraries/qtdbusextended { };
 
   qtfeedback = callPackage ../development/libraries/qtfeedback { };
@@ -212,6 +216,8 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
 
   qtmpris = callPackage ../development/libraries/qtmpris { };
 
+  qtoiio = callPackage ../development/libraries/qtoiio { };
+  
   qtpbfimageplugin = callPackage ../development/libraries/qtpbfimageplugin { };
 
   qtstyleplugins = callPackage ../development/libraries/qtstyleplugins { };
