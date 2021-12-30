From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spectral-compressor: init at unstable-2021-12-30
Date: Thu, 30 Dec 2021 22:03:23 +0000
Message-ID: <152816.patch.66c9aae40103@nixpkgs.nixlore.dev>
In-Reply-To: <152816@nixpkgs.nixlore.dev>
References: <152816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152816/commits/66c9aae4010371d1d72d28371d1a558d2f6ae76c
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/spectral-compressor/default.nix     | 76 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/applications/audio/spectral-compressor/default.nix

diff --git a/pkgs/applications/audio/spectral-compressor/default.nix b/pkgs/applications/audio/spectral-compressor/default.nix
new file mode 100644
index 000000000000..bbe5bf43edb0
--- /dev/null
+++ b/pkgs/applications/audio/spectral-compressor/default.nix
@@ -0,0 +1,76 @@
+{ lib, stdenv, fetchFromGitHub, cmake, pkg-config
+, libjack2, alsa-lib, freetype, libX11, libXrandr, libXinerama, libXext, libXcursor, fftwFloat
+}:
+
+let
+
+  # Derived from subprojects/function2.wrap
+  function2 = rec {
+    version = "4.1.0";
+    src = fetchFromGitHub {
+      owner = "Naios";
+      repo = "function2";
+      rev = version;
+      hash = "sha256-JceZU8ZvtYhFheh8BjMvjjZty4hcYxHEK+IIo5X4eSk=";
+    };
+  };
+
+  juce = rec {
+    version = "unstable-2021-04-07";
+    src = fetchFromGitHub {
+      owner = "juce-framework";
+      repo = "JUCE";
+      rev = "1a5fb5992a1a4e28e998708ed8dce2cc864a30d7";
+      sha256= "1ri7w4sz3sy5xilibg53ls9526fx7jwbv8rc54ccrqfhxqyin308";
+    };
+  };
+
+
+in  stdenv.mkDerivation rec {
+  pname = "spectral-compressor";
+  version = "unstable-2021-12-30";
+
+  src = fetchFromGitHub {
+    owner = "robbert-vdh";
+    repo = pname;
+    fetchSubmodules = true;
+    rev = "97bf23bef83a76057d808971627ce2e7f4859f2f";
+    sha256 = "sha256-YbcIWcyePbYA/3b4l69q3juJLj/H6Uxoi/Ew/4Q0xJA=";
+  };
+
+  postUnpack = ''
+  (
+  cd "$sourceRoot"
+  cp -R --no-preserve=mode,ownership ${juce.src} JUCE
+  cp -R --no-preserve=mode,ownership ${function2.src} function2
+  sed -i 's@CPMAddPackage("gh:juce-framework/JUCE.*@add_subdirectory(JUCE)@g' CMakeLists.txt
+  sed -i 's@CPMAddPackage("gh:Naios/function2.*@add_subdirectory(function2)@g' CMakeLists.txt
+  patchShebangs .
+  )
+  '';
+
+  installPhase = ''
+    mkdir -p $out/lib/vst3
+    cp -r SpectralCompressor_artefacts/Release/VST3/Spectral\ Compressor.vst3 $out/lib/vst3
+  '';
+
+  nativeBuildInputs = [ cmake pkg-config ];
+
+  buildInputs = [
+    libjack2 alsa-lib freetype libX11 libXrandr libXinerama libXext
+    libXcursor fftwFloat
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_AR=${stdenv.cc.cc}/bin/gcc-ar"
+    "-DCMAKE_RANLIB=${stdenv.cc.cc}/bin/gcc-ranlib"
+  ];
+
+  meta = with lib; {
+    description = "Everything can be pink noise if you try hard enough!";
+    homepage = "https://github.com/robbert-vdh/spectral-compressor";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ magnetophon ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f55236979167..4650c4c797c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26134,6 +26134,8 @@ with pkgs;
 
   singularity = callPackage ../applications/virtualization/singularity { };
 
+  spectral-compressor = callPackage ../applications/audio/spectral-compressor  { };
+
   spectmorph = callPackage ../applications/audio/spectmorph { };
 
   smallwm = callPackage ../applications/window-managers/smallwm { };
