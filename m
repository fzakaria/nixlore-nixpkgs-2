From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] MoniqueMonosynth: init at 2022-05-02
Date: Thu, 26 May 2022 21:08:52 +0000
Message-ID: <174801.patch.a230a33c5ff0@nixpkgs.nixlore.dev>
In-Reply-To: <174801@nixpkgs.nixlore.dev>
References: <174801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174801/commits/a230a33c5ff091e80844a9438cf73e04eda1fe15
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/MoniqueMonosynth/default.nix        | 96 +++++++++++++++++++
 .../MoniqueMonosynth/no-lto-no-werror.patch   | 20 ++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 118 insertions(+)
 create mode 100644 pkgs/applications/audio/MoniqueMonosynth/default.nix
 create mode 100644 pkgs/applications/audio/MoniqueMonosynth/no-lto-no-werror.patch

diff --git a/pkgs/applications/audio/MoniqueMonosynth/default.nix b/pkgs/applications/audio/MoniqueMonosynth/default.nix
new file mode 100644
index 000000000000..c92290968be9
--- /dev/null
+++ b/pkgs/applications/audio/MoniqueMonosynth/default.nix
@@ -0,0 +1,96 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, pkg-config
+, alsa-lib
+, curl
+, freetype
+, libjack2
+, libX11
+, libXcursor
+, libXext
+, libXinerama
+, libXrandr
+, lv2
+, pcre
+, util-linux
+, webkitgtk
+}:
+
+let
+  juce-lv2 = fetchFromGitHub {
+    owner = "lv2-porting-project";
+    repo = "JUCE";
+    rev = "5106d9d77b892c22afcb9379c13982f270429e2e";
+    hash = "sha256-bpZJ5NEDRfMtmx0RkKQFZWqS/SnYAFRhrDg9MSphh4c=";
+  };
+in
+stdenv.mkDerivation {
+  # Use TitleCase to align with the binary name
+  pname = "MoniqueMonosynth";
+  version = "2022-05-02";
+
+  src = fetchFromGitHub {
+    owner = "surge-synthesizer";
+    repo = "monique-monosynth";
+    rev = "ba94f7bf926908345a3f61eb91e43421df60dd1c";
+    hash = "sha256-6YRfF/UlqiXAmayfzGOLqq4ND/H4kPzWe4tVD0IXR4Y=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ cmake pkg-config ];
+
+  buildInputs = [
+    alsa-lib
+    curl
+    freetype
+    libjack2
+    libX11
+    libXcursor
+    libXext
+    libXinerama
+    libXrandr
+    lv2
+    pcre
+    util-linux
+    webkitgtk
+  ];
+
+  cmakeFlags = [
+    "-DJUCE_SUPPORTS_LV2=ON"
+    "-DMONIQUE_JUCE_PATH=${juce-lv2}"
+  ];
+
+  # LTO introduces "undefined references to ..." at link time
+  # -Werror produces errors with recent versions of GCC (and is discouraged)
+  patches = [ ./no-lto-no-werror.patch ];
+
+  # JUCE dlopen's these at runtime, crashes without them
+  NIX_LDFLAGS = (toString [
+    "-lX11"
+    "-lXext"
+    "-lXcursor"
+    "-lXinerama"
+    "-lXrandr"
+  ]);
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/lib/vst3
+    mkdir -p $out/lib/lv2
+
+    cp -r MoniqueMonosynth_artefacts/Release/LV2/MoniqueMonosynth.lv2 $out/lib/lv2
+    cp -r MoniqueMonosynth_artefacts/Release/VST3/MoniqueMonosynth.vst3 $out/lib/vst3
+    cp -r MoniqueMonosynth_artefacts/Release/Standalone/MoniqueMonosynth $out/bin
+  '';
+
+  meta = with lib; {
+    description = "A monophonic synth from Thomas Arndt";
+    homepage = "https://github.com/surge-synthesizer/monique-monosynth";
+    license = with licenses; [ gpl3Only mit ];
+    # Assumed to be the same as for Surge-XT
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ minijackson ];
+  };
+}
diff --git a/pkgs/applications/audio/MoniqueMonosynth/no-lto-no-werror.patch b/pkgs/applications/audio/MoniqueMonosynth/no-lto-no-werror.patch
new file mode 100644
index 000000000000..a09317869733
--- /dev/null
+++ b/pkgs/applications/audio/MoniqueMonosynth/no-lto-no-werror.patch
@@ -0,0 +1,20 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 0781791e481..de0da6a5880 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -187,7 +187,6 @@ target_link_libraries(${PROJECT_NAME}
+     juce::juce_gui_extra
+   PUBLIC
+     juce::juce_recommended_config_flags
+-    juce::juce_recommended_lto_flags
+ 
+     monique::oddsound-mts
+     )
+@@ -210,7 +209,6 @@ if(APPLE)
+ elseif(UNIX)
+   message(STATUS "Turning off a legitimate compiler warning" )
+   target_compile_options(${PROJECT_NAME} PUBLIC
+-    -Werror
+     -Wno-deprecated-declarations
+     # -ftime-trace
+     )
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98c681368583..3e9821a9fefb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28266,6 +28266,8 @@ with pkgs;
 
   mm-common = callPackage ../development/libraries/mm-common { };
 
+  MoniqueMonosynth = callPackage ../applications/audio/MoniqueMonosynth { };
+
   mpc-qt = libsForQt5.callPackage ../applications/video/mpc-qt { };
 
   mps-youtube = callPackage ../applications/misc/mps-youtube { };
