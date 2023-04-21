From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] tillitis-firmware-usb2serial: init at 23.03.1
Date: Fri, 21 Apr 2023 07:30:03 +0000
Message-ID: <227404.patch.ac84126b8cb0@nixpkgs.nixlore.dev>
In-Reply-To: <227404@nixpkgs.nixlore.dev>
References: <227404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227404/commits/ac84126b8cb0ae6cb7634dceab9fe0ebf687b483
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tillitis/firmware-usb2serial.nix | 45 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  1 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/misc/tillitis/firmware-usb2serial.nix

diff --git a/pkgs/misc/tillitis/firmware-usb2serial.nix b/pkgs/misc/tillitis/firmware-usb2serial.nix
new file mode 100644
index 000000000000..af2d32c175d3
--- /dev/null
+++ b/pkgs/misc/tillitis/firmware-usb2serial.nix
@@ -0,0 +1,45 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, callPackage
+, sdcc
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tillitis-key1-firmware-usb2serial";
+  inherit (finalAttrs.src.passthru) version;
+
+  src = callPackage ./src.nix { };
+
+  sourceRoot = "source/hw/boards/mta1-usb-v1/ch552_fw";
+
+  hardeningDisable = [ "all" ];
+
+  enableParallelBuilding = true;
+
+  buildInputs = [
+    sdcc
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp usb_device_cdc.{bin,hex} $out/
+    runHook postInstall
+  '';
+
+  dontFixup = true;
+
+  meta = import ./meta.nix { inherit lib; } // {
+    description = "Tillitis Key1 USB-to-Serial Chip Firmware";
+    longDescription = ''
+      This builds the firmware which is flashed to the Tillitis
+      Key1's on-board USB-to-Serial adapter chip.  You can use the
+      nixpkgs `chprog` tool to write this firmware into the adapter
+      chip's internal flash storage.
+    '';
+  };
+})
+
+
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3268d227ba6..a1c8ded4c9dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39751,6 +39751,7 @@ with pkgs;
   };
 
   tillitis-firmware-softcpu = callPackage ../misc/tillitis/firmware-softcpu.nix { };
+  tillitis-firmware-usb2serial = callPackage ../misc/tillitis/firmware-usb2serial.nix { };
   tillitis-gateware = callPackage ../misc/tillitis/gateware.nix { };
   tillitis-qemu = callPackage ../misc/tillitis/qemu.nix { };
 
