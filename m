From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctrlr: init at 5.3.201
Date: Fri, 20 Nov 2020 17:50:28 +0000
Message-ID: <104396.patch.2d47131a3fec@nixpkgs.nixlore.dev>
In-Reply-To: <104396@nixpkgs.nixlore.dev>
References: <104396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104396/commits/2d47131a3fecde4f6d251a147e3ec6af905595ff
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/ctrlr/default.nix     | 86 +++++++++++++++++++
 .../applications/audio/ctrlr/patch-LAudio.cpp | 21 +++++
 pkgs/top-level/all-packages.nix               |  5 ++
 3 files changed, 112 insertions(+)
 create mode 100644 pkgs/applications/audio/ctrlr/default.nix
 create mode 100644 pkgs/applications/audio/ctrlr/patch-LAudio.cpp

diff --git a/pkgs/applications/audio/ctrlr/default.nix b/pkgs/applications/audio/ctrlr/default.nix
new file mode 100644
index 000000000000..b21a13caee95
--- /dev/null
+++ b/pkgs/applications/audio/ctrlr/default.nix
@@ -0,0 +1,86 @@
+{ stdenv, fetchFromGitHub, libGL, unzip, libX11, libbfd, zlib, udev, alsaLib, freetype
+, libXrandr, libXinerama, libXext, libXcomposite, libXcursor, libiberty, zenity, which
+, makeDesktopItem }:
+
+let
+  desktopItem = makeDesktopItem rec {
+    name = "Ctrlr";
+    exec = name;
+    desktopName = name;
+    genericName = "Ctrlr MIDI panel";
+    categories = "Audio;AudioVideo;";
+  };
+in stdenv.mkDerivation rec {
+  pname = "ctrlr";
+  version = "5.3.201";
+
+  src = fetchFromGitHub {
+    owner = "RomanKubiak";
+    repo = "ctrlr";
+    # Scripts/git-revision.sh
+    rev = "179e457a5280566df65645b49bebf6b424c3f4ca";
+    sha256 = "0n4s896m2zpbhj13iz77nv2686shwgrwbsdk36f3v84gqz44925s";
+  };
+
+  patches = [
+    # doesn't build with flac support
+    ./patch-LAudio.cpp
+  ];
+
+  nativeBuildInputs = [ unzip ];
+  buildInputs = [
+    libGL libX11 libbfd zlib udev alsaLib freetype libXrandr libXinerama libXext
+    libXcomposite libXcursor libiberty
+  ];
+
+  NIX_CFLAGS_COMPILE = [
+    "-DPACKAGE_VERSION"
+    "-DJUCE_USE_FLAC=0"
+    "-I../../../../Source/Misc/include/lo"
+  ];
+
+  makeFlags = [
+    "CONFIG=Release"
+  ];
+
+  postUnpack = ''
+    pushd source/Boost
+    unzip -q boost.zip
+    popd
+  '';
+
+  postPatch = ''
+    substitute Source/Core/CtrlrRevision.template ./Source/Core/CtrlrRevision.h \
+      --replace "%REVISION%" "${version}" \
+      --replace "%REVISION_DATE%" ""
+    substituteInPlace Builds/Generated/Linux/Standalone/Makefile \
+      --replace "libbfd-\$(ARCH).a" "-lbfd" --replace "libiberty-\$(ARCH).a" "-liberty"
+    substituteInPlace Juce/modules/juce_gui_basics/native/juce_linux_FileChooser.cpp \
+      --replace '"which' '"${which}/bin/which' \
+      --replace '"zenity' '"${zenity}/bin/zenity'
+  '';
+
+  buildPhase = ''
+    pushd Builds/Generated/Linux/Standalone
+    make -j$NIX_BUILD_CORES $makeFlags
+    popd
+    pushd Builds/Generated/Linux/VST
+    make -j$NIX_BUILD_CORES $makeFlags
+    popd
+  '';
+
+  installPhase = ''
+    install -D -m755 Bin/Ctrlr $out/bin/Ctrlr
+    install -D -m755 Bin/libCtrlr-VST-.so $out/lib/vst/Ctrlr.so
+    install -D ${desktopItem}/share/applications/Ctrlr.desktop \
+      $out/share/applications/Ctrlr.desktop
+  '';
+
+  meta = with stdenv.lib; {
+    description = "MIDI editor for all your hardware";
+    homepage = "https://ctrlr.org/";
+    license = with licenses; [ gpl2 bsd3 ];
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ gnidorah ];
+  };
+}
diff --git a/pkgs/applications/audio/ctrlr/patch-LAudio.cpp b/pkgs/applications/audio/ctrlr/patch-LAudio.cpp
new file mode 100644
index 000000000000..80b4175567bf
--- /dev/null
+++ b/pkgs/applications/audio/ctrlr/patch-LAudio.cpp
@@ -0,0 +1,21 @@
+diff --git a/Source/Lua/JuceClasses/LAudio.cpp b/Source/Lua/JuceClasses/LAudio.cpp
+index 14749d88..0002de79 100644
+--- a/Source/Lua/JuceClasses/LAudio.cpp
++++ b/Source/Lua/JuceClasses/LAudio.cpp
+@@ -34,16 +34,6 @@ void LAudioFile::wrapForLua(lua_State *L)
+ 			.def("isCompressed", &OggVorbisAudioFormat::isCompressed)
+ 			.def("getQualityOptions", &OggVorbisAudioFormat::getQualityOptions)
+ 			.def("estimateOggFileQuality", &OggVorbisAudioFormat::estimateOggFileQuality)
+-		,
+-		class_<FlacAudioFormat>("FlacAudioFormat")
+-			.def(constructor<>())
+-			.def("canDoStereo", &FlacAudioFormat::canDoStereo)
+-			.def("canDoMono", &FlacAudioFormat::canDoMono)
+-			.def("canHandleFile", &FlacAudioFormat::canHandleFile)
+-			.def("createReaderFor", &FlacAudioFormat::createReaderFor)
+-			.def("createWriterFor", &FlacAudioFormat::createWriterFor)
+-			.def("isCompressed", &FlacAudioFormat::isCompressed)
+-			.def("getQualityOptions", &FlacAudioFormat::getQualityOptions)
+ 	];
+ }
+ 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 460a9e39e4f5..525d3f5fe0df 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1082,6 +1082,11 @@ in
 
   cpuid = callPackage ../os-specific/linux/cpuid { };
 
+  ctrlr = callPackage ../applications/audio/ctrlr {
+    stdenv = gcc8Stdenv;
+    inherit (gnome3) zenity;
+  };
+
   ctrtool = callPackage ../tools/archivers/ctrtool { };
 
   crowbar = callPackage ../tools/security/crowbar { };
