From: "=" <ido.samuelson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] added support for aarch64
Date: Thu, 10 Nov 2022 03:47:36 +0000
Message-ID: <200472.patch.962317ff0356@nixpkgs.nixlore.dev>
In-Reply-To: <200472@nixpkgs.nixlore.dev>
References: <200472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200472/commits/962317ff03563d7f14435112ce68ab277c42123b
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               | 57 ++++++++++---------
 .../science/astronomy/indilib/default.nix     |  4 ++
 .../astronomy/indilib/indi-3rdparty.nix       | 24 +++++++-
 .../astronomy/indilib/indi-firmware.nix       | 27 ++++++++-
 .../science/astronomy/indilib/indi-full.nix   |  3 +-
 5 files changed, 81 insertions(+), 34 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0257850113b8..261399fb931d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1,6 +1,6 @@
 /* List of NixOS maintainers.
-    ```nix
-    handle = {
+  ```nix
+  handle = {
       # Required
       name = "Your name";
       email = "address@example.org";
@@ -12,45 +12,45 @@
       keys = [{
         fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333";
       }];
-    };
-    ```
+  };
+  ```
 
-    where
+  where
 
-    - `handle` is the handle you are going to use in nixpkgs expressions,
-    - `name` is your, preferably real, name,
-    - `email` is your maintainer email address,
-    - `matrix` is your Matrix user ID,
-    - `github` is your GitHub handle (as it appears in the URL of your profile page, `https://github.com/<userhandle>`),
-    - `githubId` is your GitHub user ID, which can be found at `https://api.github.com/users/<userhandle>`,
-    - `keys` is a list of your PGP/GPG key fingerprints.
+  - `handle` is the handle you are going to use in nixpkgs expressions,
+  - `name` is your, preferably real, name,
+  - `email` is your maintainer email address,
+  - `matrix` is your Matrix user ID,
+  - `github` is your GitHub handle (as it appears in the URL of your profile page, `https://github.com/<userhandle>`),
+  - `githubId` is your GitHub user ID, which can be found at `https://api.github.com/users/<userhandle>`,
+  - `keys` is a list of your PGP/GPG key fingerprints.
 
-    `handle == github` is strongly preferred whenever `github` is an acceptable attribute name and is short and convenient.
+  `handle == github` is strongly preferred whenever `github` is an acceptable attribute name and is short and convenient.
 
-    If `github` begins with a numeral, `handle` should be prefixed with an underscore.
-    ```nix
-    _1example = {
+  If `github` begins with a numeral, `handle` should be prefixed with an underscore.
+  ```nix
+  _1example = {
       github = "1example";
-    };
-    ```
+  };
+  ```
 
-    Add PGP/GPG keys only if you actually use them to sign commits and/or mail.
+  Add PGP/GPG keys only if you actually use them to sign commits and/or mail.
 
-    To get the required PGP/GPG values for a key run
-    ```shell
-    gpg --fingerprint <email> | head -n 2
-    ```
+  To get the required PGP/GPG values for a key run
+  ```shell
+  gpg --fingerprint <email> | head -n 2
+  ```
 
-    !!! Note that PGP/GPG values stored here are for informational purposes only, don't use this file as a source of truth.
+  !!! Note that PGP/GPG values stored here are for informational purposes only, don't use this file as a source of truth.
 
-    More fields may be added in the future, however, in order to comply with GDPR this file should stay as minimal as possible.
+  More fields may be added in the future, however, in order to comply with GDPR this file should stay as minimal as possible.
 
-    When editing this file:
+  When editing this file:
      * keep the list alphabetically sorted
      * test the validity of the format with:
          nix-build lib/tests/maintainers.nix
 
-    See `./scripts/check-maintainer-github-handles.sh` for an example on how to work with this data.
+  See `./scripts/check-maintainer-github-handles.sh` for an example on how to work with this data.
 */
 {
   _0qq = {
@@ -8708,7 +8708,7 @@
       fingerprint = "1DE4 424D BF77 1192 5DC4  CF5E 9AED 8814 81D8 444E";
     }];
   };
-   maxbrunet = {
+  maxbrunet = {
     email = "max@brnt.mx";
     github = "maxbrunet";
     githubId = 32458727;
@@ -15920,6 +15920,7 @@
     email = "ido.samuelson@gmail.com";
     github = "realsnick";
     githubId = 1440852;
+  };
   jordanisaacs = {
     name = "Jordan Isaacs";
     email = "nix@jdisaacs.com";
diff --git a/pkgs/development/libraries/science/astronomy/indilib/default.nix b/pkgs/development/libraries/science/astronomy/indilib/default.nix
index af1406cb1720..0e8288c18b58 100644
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
diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
index 99605475891d..d5b0a51c542f 100644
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
diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix
index 9b3c30362bf0..7eac79243364 100644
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
