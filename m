From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: actually remove nativeOnly packages
Date: Fri, 04 Mar 2022 23:33:38 +0000
Message-ID: <162828.patch.c2334488f8d1@nixpkgs.nixlore.dev>
In-Reply-To: <162828@nixpkgs.nixlore.dev>
References: <162828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162828/commits/c2334488f8d14e147507138abeccdb086c020bce
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fae860361ee35e1e7cefa6c93857ce2fc3cc3500 missed an important if statement which
guarded all of these behind nativeOnly

glib and libcap are non-nativeOnly requirements that were deduplicated away with
the nativeOnly requirements, so we need to bring those back
---
 pkgs/games/steam/fhsenv.nix | 67 +++----------------------------------
 1 file changed, 4 insertions(+), 63 deletions(-)

diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index e54e87bf48b8..71d830a9fb04 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -105,6 +105,7 @@ in buildFHSUserEnv rec {
     gtk3
     dbus
     zlib
+    glib
     atk
     cairo
     freetype
@@ -130,6 +131,9 @@ in buildFHSUserEnv rec {
     openssl_1_1
     rtmpdump
 
+    # needed by getcap for vr startup
+    libcap
+
     # dependencies for mesa drivers, needed inside pressure-vessel
     mesa.drivers
     mesa.llvmPackages.llvm.lib
@@ -141,69 +145,6 @@ in buildFHSUserEnv rec {
     xorg.libxshmfence
     xorg.libXxf86vm
     libelf
-
-    # Required
-    glib
-    gtk2
-    bzip2
-
-    # Without these it silently fails
-    xorg.libXinerama
-    xorg.libXcursor
-    xorg.libXrender
-    xorg.libXScrnSaver
-    xorg.libXi
-    xorg.libSM
-    xorg.libICE
-    gnome2.GConf
-    (curl.override { gnutlsSupport = true; opensslSupport = false; })
-    nspr
-    nss
-    cups
-    libcap
-    SDL2
-    libusb1
-    dbus-glib
-    ffmpeg
-    # Only libraries are needed from those two
-    libudev0-shim
-    networkmanager098
-
-    # Verified games requirements
-    xorg.libXt
-    xorg.libXmu
-    libogg
-    libvorbis
-    SDL
-    SDL2_image
-    glew110
-    libidn
-    tbb
-
-    # Other things from runtime
-    flac
-    freeglut
-    libjpeg
-    libpng12
-    libsamplerate
-    libmikmod
-    libtheora
-    libtiff
-    pixman
-    speex
-    SDL_image
-    SDL_ttf
-    SDL_mixer
-    SDL2_ttf
-    SDL2_mixer
-    libappindicator-gtk2
-    libcaca
-    libcanberra
-    libgcrypt
-    libvpx
-    librsvg
-    xorg.libXft
-    libvdpau
   ]
   ++ steamPackages.steam-runtime-wrapped.overridePkgs
   ++ extraLibraries pkgs;
