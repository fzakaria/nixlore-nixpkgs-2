From: "Sophie Taylor" <sophie@spacekitteh.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] indi: fix patching of udev rules
Date: Wed, 08 Jun 2022 04:11:40 +0000
Message-ID: <176839.patch.31291f01a263@nixpkgs.nixlore.dev>
In-Reply-To: <176839@nixpkgs.nixlore.dev>
References: <176839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176839/commits/31291f01a263f101e3b610851b7d3b0b0c666e47
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/astronomy/indilib/default.nix        | 15 +++++++++++++++
 .../science/astronomy/indilib/indi-3rdparty.nix  | 12 ++++++------
 .../science/astronomy/indilib/indi-firmware.nix  | 16 ++++++++++++++--
 3 files changed, 35 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/science/astronomy/indilib/default.nix b/pkgs/development/libraries/science/astronomy/indilib/default.nix
index df7e6dab7809..33eec0854f38 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/default.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/default.nix
@@ -11,6 +11,8 @@
 , libjpeg
 , gsl
 , fftw
+, libev
+, bash
 }:
 
 stdenv.mkDerivation rec {
@@ -24,6 +26,18 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-HyV7JzDzYO80fgZFpIvIumYbC2yaT8C8UikxFrP6kzo=";
   };
 
+  postPatch = ''
+    for f in drivers/*/*.rules;
+    do
+      substituteInPlace $f \
+        --replace "/lib/udev/rules.d" "lib/udev/rules.d" \
+        --replace "/etc/udev/rules.d" "lib/udev/rules.d" \
+        --replace "/lib/firmware" "lib/firmware" \
+        --replace "/bin/sh" "${bash}/bin/sh"
+    done
+  '';
+
+
   nativeBuildInputs = [
     cmake
   ];
@@ -38,6 +52,7 @@ stdenv.mkDerivation rec {
     libjpeg
     gsl
     fftw
+    libev
   ];
 
   cmakeFlags = [
diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
index bfa7d5953a8f..eae8bdf93ba3 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
@@ -17,6 +17,7 @@
 , libdc1394
 , gpsd
 , ffmpeg
+, fxload
 , version
 , src
 , withFirmware ? false
@@ -38,18 +39,17 @@ stdenv.mkDerivation rec {
   ];
 
   postPatch = ''
-    for f in indi-qsi/CMakeLists.txt \
-             indi-dsi/CMakeLists.txt \
-             indi-armadillo-platypus/CMakeLists.txt \
-             indi-orion-ssg3/CMakeLists.txt
+    for f in */CMakeLists.txt \
+             */*.rules;
     do
       substituteInPlace $f \
         --replace "/lib/udev/rules.d" "lib/udev/rules.d" \
         --replace "/etc/udev/rules.d" "lib/udev/rules.d" \
-        --replace "/lib/firmware" "lib/firmware"
+        --replace "/lib/firmware" "lib/firmware" \
+        --replace "/sbin/fxload" "${fxload}/bin/fxload"
     done
-  '';
 
+  '';
   cmakeFlags = [
     "-DINDI_DATA_DIR=share/indi"
     "-DCMAKE_INSTALL_LIBDIR=lib"
diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix
index 8df126990463..6629ebd3625d 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix
@@ -17,7 +17,9 @@
 , libdc1394
 , gpsd
 , fxload
+, coreutils
 , ffmpeg
+, bash
 , version
 , src
 }:
@@ -46,9 +48,19 @@ stdenv.mkDerivation rec {
   ];
 
   postPatch = ''
-    for f in libfishcamp/CMakeLists.txt libsbig/CMakeLists.txt
+    for f in \
+     */CMakeLists.txt \
+     */*.rules;
     do
-      substituteInPlace $f --replace "/lib/firmware" "lib/firmware"
+      substituteInPlace $f \
+        --replace "/lib/udev/rules.d" "lib/udev/rules.d" \
+        --replace "/etc/udev/rules.d" "lib/udev/rules.d" \
+        --replace "/lib/firmware" "$out/lib/firmware" \
+        --replace "/sbin/fxload" "${fxload}/bin/fxload" \
+        --replace "/bin/sleep" "${coreutils}/bin/sleep" \
+        --replace "/bin/sh" "${bash}/bin/sh" \
+        --replace "/bin/echo" "echo" \
+        --replace "lib/firmware/qhy" "lib/firmware"
     done
   '';
 
