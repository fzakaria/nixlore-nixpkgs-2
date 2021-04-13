From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/27] firmwareAmlogic: Init at 2021-01-29
Date: Tue, 13 Apr 2021 21:46:51 +0000
Message-ID: <119371.patch.e3daea01c8c0@nixpkgs.nixlore.dev>
In-Reply-To: <119371@nixpkgs.nixlore.dev>
References: <119371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119371/commits/e3daea01c8c002341e7202720101689fb7628183
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is intended to provide a common source for boot firmware for
U-Boot builds for Amlogic boards.
---
 pkgs/misc/uboot/amlogic-firmware.nix | 34 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/misc/uboot/amlogic-firmware.nix

diff --git a/pkgs/misc/uboot/amlogic-firmware.nix b/pkgs/misc/uboot/amlogic-firmware.nix
new file mode 100644
index 000000000000..fe44467d960d
--- /dev/null
+++ b/pkgs/misc/uboot/amlogic-firmware.nix
@@ -0,0 +1,34 @@
+{ stdenv
+, lib
+, fetchpatch
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation {
+  pname = "amlogic-firmware";
+  version = "2021-01-29";
+
+  src = fetchFromGitHub {
+    owner = "LibreELEC";
+    repo = "amlogic-boot-fip";
+    rev = "ac20772f44b2b74c8f55331b5c91a277d0bfbc37";
+    sha256 = "1z739644655w1wbfi3456qg9k1izrmn2xci6vjh4sb55cxydja15";
+  };
+
+  installPhase = ''
+    # We're lazy... this will allow us to *just* copy everything in $out
+    rm -v LICENSE README.md
+    # Remove unneeded files; we're not re-using the downstream build infra.
+    rm -v */aml_encrypt* */fip_create
+    mkdir -p $out
+    mv -t $out/ *
+  '';
+
+  dontFixup = true;
+
+  meta = with lib; {
+    description = "Firmware Image Package (FIP) sources used to sign Amlogic U-Boot binaries";
+    license = licenses.unfreeRedistributableFirmware;
+    maintainers = with maintainers; [ samueldr ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca649b580bd7..0148e6d868dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20754,6 +20754,8 @@ in
     firmwareOdroidC4
   ;
 
+  firmwareAmlogic = callPackage ../misc/uboot/amlogic-firmware.nix {};
+
   # Upstream Barebox:
   inherit (callPackage ../misc/barebox {})
     buildBarebox
