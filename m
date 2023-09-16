From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] ubootQemuX86: passthru the firmware name
Date: Sat, 16 Sep 2023 02:07:26 +0000
Message-ID: <255404.patch.01adfb0ee157@nixpkgs.nixlore.dev>
In-Reply-To: <255404@nixpkgs.nixlore.dev>
References: <255404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255404/commits/01adfb0ee1579ba449e6613383c2633619c7e8c5
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes, a U-Boot derivation can know what is the unique binary
to load to boot on the firmware.

When it is the case, we passthru the firmware name.

This is useful for QEMU test framework to auto-detect the firmware name.
---
 pkgs/misc/uboot/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 35c6f643a6d5..0c9079214d31 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -441,6 +441,7 @@ in {
     '';
     extraMeta.platforms = [ "i686-linux" "x86_64-linux" ];
     filesToInstall = [ "u-boot.rom" ];
+    passthru.firmware = "u-boot.rom";
   };
 
   securebootUbootQemuX86 = buildUBoot {
