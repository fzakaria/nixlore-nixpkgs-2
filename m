From: "Travis Staton" <hello@travisstaton.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raspberrypi-wireless-firmware: fix broken firmware symlink
Date: Sat, 11 Mar 2023 02:42:41 +0000
Message-ID: <220590.patch.f15d0ecc3204@nixpkgs.nixlore.dev>
In-Reply-To: <220590@nixpkgs.nixlore.dev>
References: <220590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220590/commits/f15d0ecc320439626ae7278ce7250d12efe08d4b
X-GitHub-Login: tstat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/firmware/raspberrypi-wireless/default.nix           | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/firmware/raspberrypi-wireless/default.nix b/pkgs/os-specific/linux/firmware/raspberrypi-wireless/default.nix
index d7bfff7fc0ae..126fd3dfc23c 100644
--- a/pkgs/os-specific/linux/firmware/raspberrypi-wireless/default.nix
+++ b/pkgs/os-specific/linux/firmware/raspberrypi-wireless/default.nix
@@ -37,6 +37,10 @@ stdenvNoCC.mkDerivation {
     # Bluetooth firmware
     cp -rv "$NIX_BUILD_TOP/bluez-firmware/broadcom/." "$out/lib/firmware/brcm"
 
+    # brcmfmac43455-stdio.bin is a symlink to the non-existent path: ../cypress/cyfmac43455-stdio.bin.
+    # See https://github.com/RPi-Distro/firmware-nonfree/issues/26
+    ln -s "./cyfmac43455-sdio-standard.bin" "$out/lib/firmware/cypress/cyfmac43455-sdio.bin"
+
     runHook postInstall
   '';
 
