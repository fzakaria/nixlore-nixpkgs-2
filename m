From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] qmk: rewrite expression
Date: Sun, 17 Jan 2021 15:28:09 +0000
Message-ID: <109639.patch.072757a8009d@nixpkgs.nixlore.dev>
In-Reply-To: <109639@nixpkgs.nixlore.dev>
References: <109639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109639/commits/072757a8009d23add5a80053ab68fbd2517c7603
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just a rewrite of the QMK expression, in order to accomodate the future
QMK CLI tools.
---
 pkgs/development/misc/qmk/firmware.nix | 67 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  7 +++
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/misc/qmk/firmware.nix

diff --git a/pkgs/development/misc/qmk/firmware.nix b/pkgs/development/misc/qmk/firmware.nix
new file mode 100644
index 000000000000..0c27cb997c84
--- /dev/null
+++ b/pkgs/development/misc/qmk/firmware.nix
@@ -0,0 +1,67 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, avrgcc
+, avrbinutils
+, gcc-arm-embedded
+, gcc-armhf-embedded
+, teensy-loader-cli
+, dfu-programmer
+, dfu-util
+}:
+
+stdenv.mkDerivation rec {
+  pname = "qmk_firmware";
+  version = "0.6.144";
+
+  src = fetchFromGitHub {
+    owner = "qmk";
+    repo = pname;
+    rev = version;
+    sha256 = "0m71f9w32ksqjkrwhqwhr74q5v3pr38bihjyb9ks0k5id0inhrjn";
+    fetchSubmodules = true;
+  };
+  postPatch = ''
+    substituteInPlace tmk_core/arm_atsam.mk \
+      --replace arm-none-eabi arm-none-eabihf
+    rm keyboards/handwired/frenchdev/rules.mk
+    rm keyboards/dk60/rules.mk
+  '';
+
+  nativeBuildInputs = [
+    avrgcc
+    avrbinutils
+    gcc-arm-embedded
+    gcc-armhf-embedded
+    teensy-loader-cli
+    dfu-programmer
+    dfu-util
+  ];
+
+  buildFlags = [ "all:default" ];
+
+  NIX_CFLAGS_COMPILE = "-Wno-error";
+
+  doCheck = true;
+
+  checkTarget = "test:all";
+
+  installPhase = ''
+    mkdir $out
+  '';
+
+  meta = with lib; {
+    homepage = "https://qmk.fm";
+    description = "Open-source keyboard firmware for ATMEL AVR and ARM USB families";
+    longDescription = ''      
+      QMK (Quantum Mechanical Keyboard) is an open source community centered
+      around developing computer input devices. The community encompasses all
+      sorts of input devices, such as keyboards, mice, and MIDI devices. A core
+      group of collaborators maintains QMK Firmware, QMK Configurator, QMK
+      Toolbox, qmk.fm, and this documentation with the help of community members
+      like you.
+    '';
+    license = with licenses; gpl2Plus;
+    maintainers = with maintainers; [ AndersonTorres ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1c36fc0c57d..030b922b6cb7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30703,6 +30703,13 @@ in
 
   pentablet-driver = libsForQt5.callPackage ../misc/drivers/pentablet-driver { };
 
+  qmk_firmware = callPackage ../development/misc/qmk/firmware.nix {
+    avrgcc = pkgsCross.avr.buildPackages.gcc;
+    avrbinutils = pkgsCross.avr.buildPackages.binutils;
+    gcc-arm-embedded = pkgsCross.arm-embedded.buildPackages.gcc;
+    gcc-armhf-embedded = pkgsCross.armhf-embedded.buildPackages.gcc;
+  };
+
   new-session-manager = callPackage ../applications/audio/new-session-manager { };
 
   newlib = callPackage ../development/misc/newlib { };
