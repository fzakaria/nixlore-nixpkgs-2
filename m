From: "Julien Mourer" <getkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add defaultText
Date: Sun, 06 Mar 2022 14:13:12 +0000
Message-ID: <163014.patch.59406a58f10b@nixpkgs.nixlore.dev>
In-Reply-To: <163014@nixpkgs.nixlore.dev>
References: <163014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163014/commits/59406a58f10b1769e7d2cb626f90d4b5cd715697
X-GitHub-Login: getkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Lassulus <github@lassul.us>
---
 nixos/modules/hardware/all-firmware.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/hardware/all-firmware.nix b/nixos/modules/hardware/all-firmware.nix
index 550a40068248..74678416a15a 100644
--- a/nixos/modules/hardware/all-firmware.nix
+++ b/nixos/modules/hardware/all-firmware.nix
@@ -28,6 +28,7 @@ in {
 
     hardware.enableRedistributableFirmware = mkOption {
       default = config.hardware.enableAllFirmware;
+      defaultText = lib.literalExpression "config.hardware.enableAllFirmware";
       type = types.bool;
       description = ''
         Turn on this option if you want to enable all the firmware with a license allowing redistribution.
