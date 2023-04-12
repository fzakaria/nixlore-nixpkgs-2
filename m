From: "dansbandit" <4530687+dansbandit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 86Box: init at 3.11
Date: Wed, 12 Apr 2023 22:36:07 +0000
Message-ID: <225947.patch.02c2a1d8880e@nixpkgs.nixlore.dev>
In-Reply-To: <225947@nixpkgs.nixlore.dev>
References: <225947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225947/commits/02c2a1d8880e18a63e07d2558ae4eddfb802c84f
X-GitHub-Login: dansbandit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/86Box/default.nix | 73 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/applications/emulators/86Box/default.nix

diff --git a/pkgs/applications/emulators/86Box/default.nix b/pkgs/applications/emulators/86Box/default.nix
new file mode 100644
index 000000000000..39ef90d69f9b
--- /dev/null
+++ b/pkgs/applications/emulators/86Box/default.nix
@@ -0,0 +1,73 @@
+{ stdenv
+, lib
+, fetchzip
+, SDL2
+, alsa-lib
+, cmake
+, coreutils
+, extra-cmake-modules
+, faudio
+, freetype
+, hicolor-icon-theme
+, jack2
+, libevdev
+, libpng
+, openal
+, pkg-config
+, qt5
+, rtmidi
+, soundfont-fluid
+, vulkan-tools
+, wayland
+, withALSA ? true }:
+
+stdenv.mkDerivation rec {
+  pname = "86Box";
+  version = "3.11";
+
+  src = fetchzip {
+    url = "https://github.com/86Box/86Box/archive/refs/tags/v${version}.tar.gz";
+    stripRoot = false;
+    sha256 = "HwL1A5y63wJvCf+8dq84dGC+y6417DnbsGUldI9AMJk=";
+  };
+
+  nativeBuildInputs = [ cmake extra-cmake-modules pkg-config qt5.wrapQtAppsHook];
+  qtWrapperArgs = [ ''--prefix PATH : "${runtimeLibs}"'' ];
+
+  buildInputs = [ coreutils SDL2 openal freetype rtmidi qt5.qtbase qt5.qttools qt5.qtwayland libevdev wayland jack2 vulkan-tools faudio libpng ]
+    ++ lib.optional withALSA alsa-lib;
+
+  dontUseCmakeConfigure = true;
+
+  runtimeLibs = lib.makeLibraryPath [ qt5.qtwayland hicolor-icon-theme soundfont-fluid];
+
+  preConfigure = ''
+    cmake -B /build/source/86Box-${version}/build -S /build/source/86Box-${version} -D CMAKE_TOOLCHAIN_FILE=/build/source/86Box-${version}/cmake/flags-gcc-x86_64.cmake
+    cd /build/source/86Box-${version}/build
+  '';
+
+  installPhase = ''
+    runHook preInstall;
+    for i in 48x48 64x64 72x72 96x96 128x128 192x192 256x256 512x512; do
+      install -Dm644 "/build/source/86Box-${version}/src/unix/assets/$i/net.86box.86Box.png" -t "$out/share/icons/hicolor/$i/apps"
+    done
+    install -Dm644 /build/source/86Box-${version}/src/unix/assets/net.86box.86Box.desktop -t $out/share/applications/
+    install -Dm755 /build/source/86Box-${version}/build/src/86Box -t $out/bin/
+    runHook postInstall;
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : "${runtimeLibs}" )
+    substituteInPlace $out/share/applications/net.86box.86Box.desktop \
+      --replace "Exec=86Box" "Exec=$out/bin/86Box"
+  '';
+
+  meta = with lib; {
+    description = "Emulator of x86-based machines based on PCem";
+    homepage = "https://86box.net";
+    license = licenses.gpl2Only;
+    maintainers = [ maintainers.dansbandit ];
+    platforms = platforms.linux ++ platforms.windows;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85c68885d771..6fbc649375d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2120,6 +2120,8 @@ with pkgs;
 
   ### APPLICATIONS/EMULATORS
 
+  _86Box = callPackage ../applications/emulators/86Box { };
+
   atari800 = callPackage ../applications/emulators/atari800 { };
 
   ataripp = callPackage ../applications/emulators/atari++ { };
