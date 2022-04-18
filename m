From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] higan: move to bsnes/ subdir
Date: Mon, 18 Apr 2022 01:54:17 +0000
Message-ID: <169147.patch.d575f8647912@nixpkgs.nixlore.dev>
In-Reply-To: <169147@nixpkgs.nixlore.dev>
References: <169147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169147/commits/d575f86479128f03983ef38f32d4e0856669c4a1
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bsnes/higan/001-include-cmath.patch       |   8 +
 .../bsnes/higan/002-sips-to-png2icns.patch    |  24 +++
 .../emulators/bsnes/higan/default.nix         | 155 ++++++++++++++++++
 .../emulators/higan/001-include-cmath.patch   |   8 -
 .../higan/002-sips-to-png2icns.patch          |  24 ---
 pkgs/applications/emulators/higan/default.nix | 155 ------------------
 pkgs/top-level/all-packages.nix               |   2 +-
 7 files changed, 188 insertions(+), 188 deletions(-)
 create mode 100644 pkgs/applications/emulators/bsnes/higan/001-include-cmath.patch
 create mode 100644 pkgs/applications/emulators/bsnes/higan/002-sips-to-png2icns.patch
 create mode 100644 pkgs/applications/emulators/bsnes/higan/default.nix
 delete mode 100644 pkgs/applications/emulators/higan/001-include-cmath.patch
 delete mode 100644 pkgs/applications/emulators/higan/002-sips-to-png2icns.patch
 delete mode 100644 pkgs/applications/emulators/higan/default.nix

diff --git a/pkgs/applications/emulators/bsnes/higan/001-include-cmath.patch b/pkgs/applications/emulators/bsnes/higan/001-include-cmath.patch
new file mode 100644
index 000000000000..67644e656aa7
--- /dev/null
+++ b/pkgs/applications/emulators/bsnes/higan/001-include-cmath.patch
@@ -0,0 +1,8 @@
+diff -Naur source-old/higan/fc/ppu/ppu.cpp source-new/higan/fc/ppu/ppu.cpp
+--- source-old/higan/fc/ppu/ppu.cpp	1969-12-31 21:00:01.000000000 -0300
++++ source-new/higan/fc/ppu/ppu.cpp	2021-09-29 22:23:19.107527772 -0300
+@@ -1,3 +1,4 @@
++#include <cmath>
+ #include <fc/fc.hpp>
+ 
+ namespace higan::Famicom {
diff --git a/pkgs/applications/emulators/bsnes/higan/002-sips-to-png2icns.patch b/pkgs/applications/emulators/bsnes/higan/002-sips-to-png2icns.patch
new file mode 100644
index 000000000000..0585c8a38c72
--- /dev/null
+++ b/pkgs/applications/emulators/bsnes/higan/002-sips-to-png2icns.patch
@@ -0,0 +1,24 @@
+diff -Naur source-old/higan-ui/GNUmakefile source-new/higan-ui/GNUmakefile
+--- source-old/higan-ui/GNUmakefile	1969-12-31 21:00:01.000000000 -0300
++++ source-new/higan-ui/GNUmakefile	2021-09-29 22:35:35.744721052 -0300
+@@ -61,7 +61,7 @@
+ 	mkdir -p $(output.path)/$(name).app/Contents/Resources/
+ 	mv $(output.path)/$(name) $(output.path)/$(name).app/Contents/MacOS/$(name)
+ 	cp resource/$(name).plist $(output.path)/$(name).app/Contents/Info.plist
+-	sips -s format icns resource/$(name).png --out $(output.path)/$(name).app/Contents/Resources/$(name).icns
++	png2icns $(output.path)/$(name).app/Contents/Resources/$(name).icns resource/$(name).png
+ endif
+ 
+ verbose: nall.verbose ruby.verbose hiro.verbose all;
+diff -Naur source-old/icarus/GNUmakefile source-new/icarus/GNUmakefile
+--- source-old/icarus/GNUmakefile	1969-12-31 21:00:01.000000000 -0300
++++ source-new/icarus/GNUmakefile	2021-09-29 22:35:53.639846113 -0300
+@@ -26,7 +26,7 @@
+ 	mkdir -p $(output.path)/$(name).app/Contents/Resources/
+ 	mv $(output.path)/$(name) $(output.path)/$(name).app/Contents/MacOS/$(name)
+ 	cp resource/$(name).plist $(output.path)/$(name).app/Contents/Info.plist
+-	sips -s format icns resource/$(name).png --out $(output.path)/$(name).app/Contents/Resources/$(name).icns
++	png2icns $(output.path)/$(name).app/Contents/Resources/$(name).icns resource/$(name).png
+ endif
+ 
+ verbose: hiro.verbose nall.verbose all;
diff --git a/pkgs/applications/emulators/bsnes/higan/default.nix b/pkgs/applications/emulators/bsnes/higan/default.nix
new file mode 100644
index 000000000000..c5f38a040c1f
--- /dev/null
+++ b/pkgs/applications/emulators/bsnes/higan/default.nix
@@ -0,0 +1,155 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, SDL2
+, alsa-lib
+, gtk3
+, gtksourceview3
+, libGL
+, libGLU
+, libX11
+, libXv
+, libao
+, libpulseaudio
+, openal
+, pkg-config
+, runtimeShell
+, udev
+# Darwin dependencies
+, libicns
+, darwin
+}:
+
+stdenv.mkDerivation rec {
+  pname = "higan";
+  version = "115+unstable=2021-08-18";
+
+  src = fetchFromGitHub {
+    owner = "higan-emu";
+    repo = "higan";
+    rev = "9bf1b3314b2bcc73cbc11d344b369c31562aff10";
+    hash = "sha256-HZItJ97x20OjFKv2OVbMja7g+c1ZXcgcaC/XDe3vMZM=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ] ++ lib.optionals stdenv.isDarwin [
+    libicns
+  ];
+
+  buildInputs = [
+    SDL2
+    libao
+  ] ++ lib.optionals stdenv.isLinux [
+    alsa-lib
+    gtk3
+    gtksourceview3
+    libGL
+    libGLU
+    libX11
+    libXv
+    libpulseaudio
+    openal
+    udev
+  ]
+  ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+    Carbon
+    Cocoa
+    OpenAL
+    OpenGL
+  ]);
+
+  patches = [
+    # Includes cmath header
+    ./001-include-cmath.patch
+    # Uses png2icns instead of sips
+    ./002-sips-to-png2icns.patch
+  ];
+
+  dontConfigure = true;
+
+  enableParallelBuilding = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    make -j $NIX_BUILD_CORES compiler=${stdenv.cc.targetPrefix}c++ \
+         platform=linux openmp=true hiro=gtk3 build=accuracy local=false \
+         cores="cv fc gb gba md ms msx ngp pce sfc sg ws" -C higan-ui
+    make -j $NIX_BUILD_CORES compiler=${stdenv.cc.targetPrefix}c++ \
+         platform=linux openmp=true hiro=gtk3 -C icarus
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+  '' + (if stdenv.isDarwin then ''
+    mkdir ${placeholder "out"}
+    mv higan/out/higan.app ${placeholder "out"}/
+    mv icarus/out/icarus.app ${placeholder "out"}/
+  '' else ''
+    install -d ${placeholder "out"}/bin
+    install higan-ui/out/higan -t ${placeholder "out"}/bin/
+    install icarus/out/icarus -t ${placeholder "out"}/bin/
+
+    install -d ${placeholder "out"}/share/applications
+    install higan-ui/resource/higan.desktop -t ${placeholder "out"}/share/applications/
+    install icarus/resource/icarus.desktop -t ${placeholder "out"}/share/applications/
+
+    install -d ${placeholder "out"}/share/pixmaps
+    install higan/higan/resource/higan.svg ${placeholder "out"}/share/pixmaps/higan-icon.svg
+    install higan/higan/resource/logo.png ${placeholder "out"}/share/pixmaps/higan-icon.png
+    install icarus/resource/icarus.svg ${placeholder "out"}/share/pixmaps/icarus-icon.svg
+    install icarus/resource/icarus.png ${placeholder "out"}/share/pixmaps/icarus-icon.png
+  '') + ''
+    install -d ${placeholder "out"}/share/higan
+    cp -rd extras/ higan/System/ ${placeholder "out"}/share/higan/
+
+    install -d ${placeholder "out"}/share/icarus
+    cp -rd icarus/Database icarus/Firmware ${placeholder "out"}/share/icarus/
+  '' + (
+    # A dirty workaround, suggested by @cpages:
+    # we create a first-run script to populate
+    # $HOME with all the stuff needed at runtime
+    let
+      dest = if stdenv.isDarwin
+           then "\\$HOME/Library/Application Support/higan"
+           else "\\$HOME/higan";
+    in ''
+    mkdir -p ${placeholder "out"}/bin
+    cat <<EOF > ${placeholder "out"}/bin/higan-init.sh
+    #!${runtimeShell}
+
+    cp --recursive --update ${placeholder "out"}/share/higan/System/ "${dest}"/
+
+    EOF
+
+    chmod +x ${placeholder "out"}/bin/higan-init.sh
+  '') + ''
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/higan-emu/higan";
+    description = "An open-source, cycle-accurate multi-system emulator";
+    longDescription = ''
+      higan is a multi-system emulator, originally developed by Near, with an
+      uncompromising focus on accuracy and code readability.
+
+      It currently emulates the following systems: Famicom, Famicom Disk System,
+      Super Famicom, Super Game Boy, Game Boy, Game Boy Color, Game Boy Advance,
+      Game Boy Player, SG-1000, SC-3000, Master System, Game Gear, Mega Drive,
+      Mega CD, PC Engine, SuperGrafx, MSX, MSX2, ColecoVision, Neo Geo Pocket,
+      Neo Geo Pocket Color, WonderSwan, WonderSwan Color, SwanCrystal, Pocket
+      Challenge V2.
+    '';
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ AndersonTorres ];
+    platforms = platforms.unix;
+    broken = stdenv.isDarwin;
+  };
+}
+# TODO: select between Qt, GTK2 and GTK3
diff --git a/pkgs/applications/emulators/higan/001-include-cmath.patch b/pkgs/applications/emulators/higan/001-include-cmath.patch
deleted file mode 100644
index 67644e656aa7..000000000000
--- a/pkgs/applications/emulators/higan/001-include-cmath.patch
+++ /dev/null
@@ -1,8 +0,0 @@
-diff -Naur source-old/higan/fc/ppu/ppu.cpp source-new/higan/fc/ppu/ppu.cpp
---- source-old/higan/fc/ppu/ppu.cpp	1969-12-31 21:00:01.000000000 -0300
-+++ source-new/higan/fc/ppu/ppu.cpp	2021-09-29 22:23:19.107527772 -0300
-@@ -1,3 +1,4 @@
-+#include <cmath>
- #include <fc/fc.hpp>
- 
- namespace higan::Famicom {
diff --git a/pkgs/applications/emulators/higan/002-sips-to-png2icns.patch b/pkgs/applications/emulators/higan/002-sips-to-png2icns.patch
deleted file mode 100644
index 0585c8a38c72..000000000000
--- a/pkgs/applications/emulators/higan/002-sips-to-png2icns.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff -Naur source-old/higan-ui/GNUmakefile source-new/higan-ui/GNUmakefile
---- source-old/higan-ui/GNUmakefile	1969-12-31 21:00:01.000000000 -0300
-+++ source-new/higan-ui/GNUmakefile	2021-09-29 22:35:35.744721052 -0300
-@@ -61,7 +61,7 @@
- 	mkdir -p $(output.path)/$(name).app/Contents/Resources/
- 	mv $(output.path)/$(name) $(output.path)/$(name).app/Contents/MacOS/$(name)
- 	cp resource/$(name).plist $(output.path)/$(name).app/Contents/Info.plist
--	sips -s format icns resource/$(name).png --out $(output.path)/$(name).app/Contents/Resources/$(name).icns
-+	png2icns $(output.path)/$(name).app/Contents/Resources/$(name).icns resource/$(name).png
- endif
- 
- verbose: nall.verbose ruby.verbose hiro.verbose all;
-diff -Naur source-old/icarus/GNUmakefile source-new/icarus/GNUmakefile
---- source-old/icarus/GNUmakefile	1969-12-31 21:00:01.000000000 -0300
-+++ source-new/icarus/GNUmakefile	2021-09-29 22:35:53.639846113 -0300
-@@ -26,7 +26,7 @@
- 	mkdir -p $(output.path)/$(name).app/Contents/Resources/
- 	mv $(output.path)/$(name) $(output.path)/$(name).app/Contents/MacOS/$(name)
- 	cp resource/$(name).plist $(output.path)/$(name).app/Contents/Info.plist
--	sips -s format icns resource/$(name).png --out $(output.path)/$(name).app/Contents/Resources/$(name).icns
-+	png2icns $(output.path)/$(name).app/Contents/Resources/$(name).icns resource/$(name).png
- endif
- 
- verbose: hiro.verbose nall.verbose all;
diff --git a/pkgs/applications/emulators/higan/default.nix b/pkgs/applications/emulators/higan/default.nix
deleted file mode 100644
index c5f38a040c1f..000000000000
--- a/pkgs/applications/emulators/higan/default.nix
+++ /dev/null
@@ -1,155 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, SDL2
-, alsa-lib
-, gtk3
-, gtksourceview3
-, libGL
-, libGLU
-, libX11
-, libXv
-, libao
-, libpulseaudio
-, openal
-, pkg-config
-, runtimeShell
-, udev
-# Darwin dependencies
-, libicns
-, darwin
-}:
-
-stdenv.mkDerivation rec {
-  pname = "higan";
-  version = "115+unstable=2021-08-18";
-
-  src = fetchFromGitHub {
-    owner = "higan-emu";
-    repo = "higan";
-    rev = "9bf1b3314b2bcc73cbc11d344b369c31562aff10";
-    hash = "sha256-HZItJ97x20OjFKv2OVbMja7g+c1ZXcgcaC/XDe3vMZM=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-  ] ++ lib.optionals stdenv.isDarwin [
-    libicns
-  ];
-
-  buildInputs = [
-    SDL2
-    libao
-  ] ++ lib.optionals stdenv.isLinux [
-    alsa-lib
-    gtk3
-    gtksourceview3
-    libGL
-    libGLU
-    libX11
-    libXv
-    libpulseaudio
-    openal
-    udev
-  ]
-  ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
-    Carbon
-    Cocoa
-    OpenAL
-    OpenGL
-  ]);
-
-  patches = [
-    # Includes cmath header
-    ./001-include-cmath.patch
-    # Uses png2icns instead of sips
-    ./002-sips-to-png2icns.patch
-  ];
-
-  dontConfigure = true;
-
-  enableParallelBuilding = true;
-
-  buildPhase = ''
-    runHook preBuild
-
-    make -j $NIX_BUILD_CORES compiler=${stdenv.cc.targetPrefix}c++ \
-         platform=linux openmp=true hiro=gtk3 build=accuracy local=false \
-         cores="cv fc gb gba md ms msx ngp pce sfc sg ws" -C higan-ui
-    make -j $NIX_BUILD_CORES compiler=${stdenv.cc.targetPrefix}c++ \
-         platform=linux openmp=true hiro=gtk3 -C icarus
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-  '' + (if stdenv.isDarwin then ''
-    mkdir ${placeholder "out"}
-    mv higan/out/higan.app ${placeholder "out"}/
-    mv icarus/out/icarus.app ${placeholder "out"}/
-  '' else ''
-    install -d ${placeholder "out"}/bin
-    install higan-ui/out/higan -t ${placeholder "out"}/bin/
-    install icarus/out/icarus -t ${placeholder "out"}/bin/
-
-    install -d ${placeholder "out"}/share/applications
-    install higan-ui/resource/higan.desktop -t ${placeholder "out"}/share/applications/
-    install icarus/resource/icarus.desktop -t ${placeholder "out"}/share/applications/
-
-    install -d ${placeholder "out"}/share/pixmaps
-    install higan/higan/resource/higan.svg ${placeholder "out"}/share/pixmaps/higan-icon.svg
-    install higan/higan/resource/logo.png ${placeholder "out"}/share/pixmaps/higan-icon.png
-    install icarus/resource/icarus.svg ${placeholder "out"}/share/pixmaps/icarus-icon.svg
-    install icarus/resource/icarus.png ${placeholder "out"}/share/pixmaps/icarus-icon.png
-  '') + ''
-    install -d ${placeholder "out"}/share/higan
-    cp -rd extras/ higan/System/ ${placeholder "out"}/share/higan/
-
-    install -d ${placeholder "out"}/share/icarus
-    cp -rd icarus/Database icarus/Firmware ${placeholder "out"}/share/icarus/
-  '' + (
-    # A dirty workaround, suggested by @cpages:
-    # we create a first-run script to populate
-    # $HOME with all the stuff needed at runtime
-    let
-      dest = if stdenv.isDarwin
-           then "\\$HOME/Library/Application Support/higan"
-           else "\\$HOME/higan";
-    in ''
-    mkdir -p ${placeholder "out"}/bin
-    cat <<EOF > ${placeholder "out"}/bin/higan-init.sh
-    #!${runtimeShell}
-
-    cp --recursive --update ${placeholder "out"}/share/higan/System/ "${dest}"/
-
-    EOF
-
-    chmod +x ${placeholder "out"}/bin/higan-init.sh
-  '') + ''
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/higan-emu/higan";
-    description = "An open-source, cycle-accurate multi-system emulator";
-    longDescription = ''
-      higan is a multi-system emulator, originally developed by Near, with an
-      uncompromising focus on accuracy and code readability.
-
-      It currently emulates the following systems: Famicom, Famicom Disk System,
-      Super Famicom, Super Game Boy, Game Boy, Game Boy Color, Game Boy Advance,
-      Game Boy Player, SG-1000, SC-3000, Master System, Game Gear, Mega Drive,
-      Mega CD, PC Engine, SuperGrafx, MSX, MSX2, ColecoVision, Neo Geo Pocket,
-      Neo Geo Pocket Color, WonderSwan, WonderSwan Color, SwanCrystal, Pocket
-      Challenge V2.
-    '';
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = platforms.unix;
-    broken = stdenv.isDarwin;
-  };
-}
-# TODO: select between Qt, GTK2 and GTK3
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 927e4645e49f..06cdb49f1ab4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1377,7 +1377,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Cocoa OpenAL;
   };
 
-  higan = callPackage ../applications/emulators/higan { };
+  higan = callPackage ../applications/emulators/bsnes/higan { };
 
   ### APPLICATIONS/EMULATORS/DOLPHIN-EMU
 
