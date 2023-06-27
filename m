From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlt: build without qt5
Date: Tue, 27 Jun 2023 13:34:11 +0000
Message-ID: <240125.patch.5f702e92207a@nixpkgs.nixlore.dev>
In-Reply-To: <240125@nixpkgs.nixlore.dev>
References: <240125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240125/commits/5f702e92207a43e189a180950f6dc6f8c4d22cfd
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mlt/default.nix | 131 +++++++++++++++++++++
 pkgs/development/libraries/mlt/qt-5.nix    | 131 ---------------------
 pkgs/top-level/all-packages.nix            |   2 +-
 pkgs/top-level/qt5-packages.nix            |   4 +-
 4 files changed, 135 insertions(+), 133 deletions(-)
 create mode 100644 pkgs/development/libraries/mlt/default.nix
 delete mode 100644 pkgs/development/libraries/mlt/qt-5.nix

diff --git a/pkgs/development/libraries/mlt/default.nix b/pkgs/development/libraries/mlt/default.nix
new file mode 100644
index 000000000000..71fb4214b833
--- /dev/null
+++ b/pkgs/development/libraries/mlt/default.nix
@@ -0,0 +1,131 @@
+{ config
+, lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, which
+, ffmpeg
+, fftw
+, frei0r
+, libdv
+, libjack2
+, libsamplerate
+, libvorbis
+, libxml2
+, movit
+, opencv4
+, rtaudio
+, rubberband
+, sox
+, vid-stab
+, darwin
+, cudaSupport ? config.cudaSupport or false
+, cudaPackages ? { }
+, enableJackrack ? stdenv.isLinux
+, ladspa-sdk
+, ladspaPlugins
+, enablePython ? false
+, python3
+, swig
+, enableQt ? false
+, libsForQt5
+, enableSDL1 ? stdenv.isLinux
+, SDL
+, enableSDL2 ? true
+, SDL2
+, gitUpdater
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mlt";
+  version = "7.16.0";
+
+  src = fetchFromGitHub {
+    owner = "mltframework";
+    repo = "mlt";
+    rev = "v${version}";
+    hash = "sha256-Ed9CHaeJ8Rkrvfq/dZVOn/5lhHLH7B6A1Qf2xOQfWik=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    which
+  ] ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_nvcc
+  ] ++ lib.optionals enablePython [
+    python3
+    swig
+  ] ++ lib.optionals enableQt [
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    ffmpeg
+    fftw
+    frei0r
+    libdv
+    libjack2
+    libsamplerate
+    libvorbis
+    libxml2
+    movit
+    opencv4
+    rtaudio
+    rubberband
+    sox
+    vid-stab
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk_11_0.frameworks.Accelerate
+  ] ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_cudart
+  ] ++ lib.optionals enableJackrack [
+    ladspa-sdk
+    ladspaPlugins
+  ] ++ lib.optionals enableQt [
+    libsForQt5.qtbase
+    libsForQt5.qtsvg
+  ] ++ lib.optionals enableSDL1 [
+    SDL
+  ] ++ lib.optionals enableSDL2 [
+    SDL2
+  ];
+
+  outputs = [ "out" "dev" ];
+
+  cmakeFlags = [
+    # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
+    "-DCMAKE_SKIP_BUILD_RPATH=ON"
+    "-DMOD_OPENCV=ON"
+  ] ++ lib.optionals enablePython [
+    "-DSWIG_PYTHON=ON"
+  ];
+
+  qtWrapperArgs = [
+    "--prefix FREI0R_PATH : ${frei0r}/lib/frei0r-1"
+  ] ++ lib.optionals enableJackrack [
+    "--prefix LADSPA_PATH : ${ladspaPlugins}/lib/ladspa"
+  ];
+
+  postFixup = ''
+    substituteInPlace "$dev"/lib/pkgconfig/mlt-framework-7.pc \
+      --replace '=''${prefix}//' '=/'
+  '';
+
+  passthru = {
+    inherit ffmpeg;
+  };
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
+  meta = with lib; {
+    description = "Open source multimedia framework, designed for television broadcasting";
+    homepage = "https://www.mltframework.org/";
+    license = with licenses; [ lgpl21Plus gpl2Plus ];
+    maintainers = [ maintainers.goibhniu ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/mlt/qt-5.nix b/pkgs/development/libraries/mlt/qt-5.nix
deleted file mode 100644
index bb66003dda3d..000000000000
--- a/pkgs/development/libraries/mlt/qt-5.nix
+++ /dev/null
@@ -1,131 +0,0 @@
-{ config
-, lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, pkg-config
-, which
-, ffmpeg
-, fftw
-, frei0r
-, libdv
-, libjack2
-, libsamplerate
-, libvorbis
-, libxml2
-, movit
-, opencv4
-, rtaudio
-, rubberband
-, sox
-, vid-stab
-, darwin
-, cudaSupport ? config.cudaSupport or false
-, cudaPackages ? { }
-, enableJackrack ? stdenv.isLinux
-, ladspa-sdk
-, ladspaPlugins
-, enablePython ? false
-, python3
-, swig
-, enableQt ? true
-, libsForQt5
-, enableSDL1 ? stdenv.isLinux
-, SDL
-, enableSDL2 ? true
-, SDL2
-, gitUpdater
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mlt";
-  version = "7.16.0";
-
-  src = fetchFromGitHub {
-    owner = "mltframework";
-    repo = "mlt";
-    rev = "v${version}";
-    hash = "sha256-Ed9CHaeJ8Rkrvfq/dZVOn/5lhHLH7B6A1Qf2xOQfWik=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    which
-  ] ++ lib.optionals cudaSupport [
-    cudaPackages.cuda_nvcc
-  ] ++ lib.optionals enablePython [
-    python3
-    swig
-  ] ++ lib.optionals enableQt [
-    libsForQt5.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    ffmpeg
-    fftw
-    frei0r
-    libdv
-    libjack2
-    libsamplerate
-    libvorbis
-    libxml2
-    movit
-    opencv4
-    rtaudio
-    rubberband
-    sox
-    vid-stab
-  ] ++ lib.optionals stdenv.isDarwin [
-    darwin.apple_sdk_11_0.frameworks.Accelerate
-  ] ++ lib.optionals cudaSupport [
-    cudaPackages.cuda_cudart
-  ] ++ lib.optionals enableJackrack [
-    ladspa-sdk
-    ladspaPlugins
-  ] ++ lib.optionals enableQt [
-    libsForQt5.qtbase
-    libsForQt5.qtsvg
-  ] ++ lib.optionals enableSDL1 [
-    SDL
-  ] ++ lib.optionals enableSDL2 [
-    SDL2
-  ];
-
-  outputs = [ "out" "dev" ];
-
-  cmakeFlags = [
-    # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
-    "-DCMAKE_SKIP_BUILD_RPATH=ON"
-    "-DMOD_OPENCV=ON"
-  ] ++ lib.optionals enablePython [
-    "-DSWIG_PYTHON=ON"
-  ];
-
-  qtWrapperArgs = [
-    "--prefix FREI0R_PATH : ${frei0r}/lib/frei0r-1"
-  ] ++ lib.optionals enableJackrack [
-    "--prefix LADSPA_PATH : ${ladspaPlugins}/lib/ladspa"
-  ];
-
-  postFixup = ''
-    substituteInPlace "$dev"/lib/pkgconfig/mlt-framework-7.pc \
-      --replace '=''${prefix}//' '=/'
-  '';
-
-  passthru = {
-    inherit ffmpeg;
-  };
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "v";
-  };
-
-  meta = with lib; {
-    description = "Open source multimedia framework, designed for television broadcasting";
-    homepage = "https://www.mltframework.org/";
-    license = with licenses; [ lgpl21Plus gpl2Plus ];
-    maintainers = [ maintainers.goibhniu ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0c3be6463d55..e1f6443a4afd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23351,7 +23351,7 @@ with pkgs;
 
   mlc = callPackage ../tools/system/mlc { };
 
-  mlt = libsForQt5.mlt;
+  mlt = darwin.apple_sdk_11_0.callPackage ../development/libraries/mlt { };
 
   mlib = callPackage ../development/libraries/mlib { };
 
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index fe5c65cb52fe..58c2e2001839 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -154,7 +154,9 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
 
   maui-core = libsForQt5.callPackage ../development/libraries/maui-core { };
 
-  mlt = pkgs.darwin.apple_sdk_11_0.callPackage ../development/libraries/mlt/qt-5.nix { };
+  mlt = pkgs.mlt.override {
+    enableQt = true;
+  };
 
   phonon = callPackage ../development/libraries/phonon { };
 
