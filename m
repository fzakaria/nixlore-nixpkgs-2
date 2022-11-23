From: "SnIcK" <ido.samuelson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] added support for aarch64
Date: Wed, 23 Nov 2022 19:22:53 +0000
Message-ID: <202581.patch.5c97adb328d4@nixpkgs.nixlore.dev>
In-Reply-To: <202581@nixpkgs.nixlore.dev>
References: <202581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202581/commits/5c97adb328d4b31102096df1b7a44b7a1f0b524f
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/astronomy/indilib/default.nix     |  6 +++-
 .../astronomy/indilib/indi-3rdparty.nix       | 26 +++++++++++++++--
 .../astronomy/indilib/indi-firmware.nix       | 29 +++++++++++++++++--
 .../science/astronomy/indilib/indi-full.nix   |  3 +-
 4 files changed, 55 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/science/astronomy/indilib/default.nix b/pkgs/development/libraries/science/astronomy/indilib/default.nix
index af1406cb1720..40a215ac4074 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/default.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/default.nix
@@ -4,6 +4,8 @@
 , cmake
 , cfitsio
 , libusb1
+, systemd
+, pkg-config
 , zlib
 , boost
 , libev
@@ -34,6 +36,8 @@ stdenv.mkDerivation rec {
     cfitsio
     libev
     libusb1
+    systemd
+    pkg-config
     zlib
     boost
     libnova
@@ -53,6 +57,6 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/indilib/indi/releases/tag/v${version}";
     license = licenses.lgpl2Plus;
     maintainers = with maintainers; [ hjones2199 snick ];
-    platforms = platforms.linux;
+    platforms = platforms.all;
   };
 }
diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
index 99605475891d..6484cc16a186 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
@@ -3,8 +3,11 @@
 , cmake
 , cfitsio
 , libusb1
+, systemd
 , zlib
 , boost
+, pkg-config
+, limesuite
 , libnova
 , curl
 , libjpeg
@@ -31,8 +34,25 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
-    indilib libnova curl cfitsio libusb1 zlib boost gsl gpsd
-    libjpeg libgphoto2 libraw libftdi1 libdc1394 ffmpeg fftw
+    indilib
+    libnova
+    curl
+    cfitsio
+    libusb1
+    systemd
+    zlib
+    boost
+    pkg-config
+    limesuite
+    gsl
+    gpsd
+    libjpeg
+    libgphoto2
+    libraw
+    libftdi1
+    libdc1394
+    ffmpeg
+    fftw
   ] ++ lib.optionals withFirmware [
     firmware
   ];
@@ -74,6 +94,6 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/indilib/indi-3rdparty/releases/tag/v${version}";
     license = licenses.lgpl2Plus;
     maintainers = with maintainers; [ hjones2199 snick ];
-    platforms = platforms.linux;
+    platforms = platforms.all;
   };
 }
diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix
index 9b3c30362bf0..73150c9335e0 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix
@@ -3,6 +3,8 @@
 , cmake
 , cfitsio
 , libusb1
+, pkg-config
+, systemd
 , zlib
 , boost
 , libnova
@@ -29,8 +31,24 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
-    indilib libnova curl cfitsio libusb1 zlib boost gsl gpsd
-    libjpeg libgphoto2 libraw libftdi1 libdc1394 ffmpeg fftw
+    indilib
+    libnova
+    curl
+    cfitsio
+    libusb1
+    pkg-config
+    systemd
+    zlib
+    boost
+    gsl
+    gpsd
+    libjpeg
+    libgphoto2
+    libraw
+    libftdi1
+    libdc1394
+    ffmpeg
+    fftw
   ];
 
   cmakeFlags = [
@@ -51,6 +69,11 @@ stdenv.mkDerivation rec {
     done
   '';
 
+  preFixup = ''
+    # fix missing libudev
+    ln -s ${lib.getLib systemd}/lib/libudev.so.1 $out/lib/libudev.so.1
+  '';
+
   postFixup = ''
     rm $out/lib/udev/rules.d/99-fli.rules
   '';
@@ -61,6 +84,6 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/indilib/indi-3rdparty/releases/tag/v${version}";
     license = licenses.lgpl2Plus;
     maintainers = with maintainers; [ hjones2199 snick ];
-    platforms = platforms.linux;
+    platforms = platforms.all;
   };
 }
diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-full.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-full.nix
index fae8b95cb28c..8f6b8470e87d 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/indi-full.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/indi-full.nix
@@ -15,7 +15,7 @@ let
   indi-3rdparty = callPackage ./indi-3rdparty.nix {
     version = indi-version;
     src = indi-3rdparty-src;
-    withFirmware = stdenv.isx86_64;
+    withFirmware = stdenv.isx86_64 || stdenv.isAarch64;
     firmware = indi-firmware;
   };
 in
@@ -24,7 +24,6 @@ callPackage ./indi-with-drivers.nix {
   version = indi-version;
   extraDrivers = [
     indi-3rdparty
-  ] ++ lib.optionals stdenv.isx86_64 [
     indi-firmware
   ];
 }
