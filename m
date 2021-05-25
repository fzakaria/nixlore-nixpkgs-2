From: "Marcel Novotny" <marceln@xcroco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/24] Added armTrustedFirmwareAllwinnerH616: init
Date: Tue, 25 May 2021 23:58:22 +0000
Message-ID: <124440.patch.49275201dec0@nixpkgs.nixlore.dev>
In-Reply-To: <124440@nixpkgs.nixlore.dev>
References: <124440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124440/commits/49275201dec0349fc951878f43eab0dd3034d148
X-GitHub-Login: novmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/arm-trusted-firmware/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
index d1ef173ab311..ef3dce1d93b8 100644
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
