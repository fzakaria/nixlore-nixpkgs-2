From: "Marcel Novotny" <marceln@xcroco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/24] Added armTrustedFirmwareAllwinnerH616: init
Date: Tue, 25 May 2021 23:58:12 +0000
Message-ID: <124440.patch.4cedb74b1af2@nixpkgs.nixlore.dev>
In-Reply-To: <124440@nixpkgs.nixlore.dev>
References: <124440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124440/commits/4cedb74b1af29f7c30382cb7834bc0598256b1bd
X-GitHub-Login: novmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/arm-trusted-firmware/default.nix | 6 ++++++
 pkgs/top-level/all-packages.nix            | 1 +
 2 files changed, 7 insertions(+)

diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
index f3e2f0dca239..b79a523203a5 100644
--- a/pkgs/misc/arm-trusted-firmware/default.nix
+++ b/pkgs/misc/arm-trusted-firmware/default.nix
@@ -74,6 +74,12 @@ in {
     '';
   };
 
+  armTrustedFirmwareAllwinnerH616 = buildArmTrustedFirmware rec {
+    platform = "sun50i_h616";
+    extraMeta.platforms = ["aarch64-linux"];
+    filesToInstall = ["build/${platform}/release/bl31.bin"];
+  };
+
   armTrustedFirmwareAllwinner = buildArmTrustedFirmware rec {
     platform = "sun50i_a64";
     extraMeta.platforms = ["aarch64-linux"];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5d2e41482eef..13ae272911ad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20057,6 +20057,7 @@ in
     buildArmTrustedFirmware
     armTrustedFirmwareTools
     armTrustedFirmwareAllwinner
+    armTrustedFirmwareAllwinnerH616
     armTrustedFirmwareQemu
     armTrustedFirmwareRK3328
     armTrustedFirmwareRK3399
