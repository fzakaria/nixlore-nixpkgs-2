From: "Travis Staton" <hello@travisstaton.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raspberrypi-wireless-firmware: fix broken firmware symlink
Date: Thu, 25 May 2023 18:26:45 +0000
Message-ID: <234042.patch.2dd05e940502@nixpkgs.nixlore.dev>
In-Reply-To: <234042@nixpkgs.nixlore.dev>
References: <234042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234042/commits/2dd05e94050296797fd9a736c1cb8428b15a333b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f15d0ecc320439626ae7278ce7250d12efe08d4b)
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
 
