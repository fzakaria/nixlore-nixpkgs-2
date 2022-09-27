From: "Harry Ying" <lexugeyky@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tasks/encrypted-devices: fix resume from encrypted swap
Date: Tue, 27 Sep 2022 03:25:24 +0000
Message-ID: <193134.patch.1440e0ff9ad6@nixpkgs.nixlore.dev>
In-Reply-To: <193134@nixpkgs.nixlore.dev>
References: <193134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193134/commits/1440e0ff9ad635cd076d808c9843305d77891681
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the change, encrypted-devices mount keyed partitions at postMountCommands after the resuming process in stage-1. This commit fixes that issue by not manually mounting keyed partitions.
---
 nixos/modules/tasks/encrypted-devices.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/tasks/encrypted-devices.nix b/nixos/modules/tasks/encrypted-devices.nix
index 7837a34b4984..8aac22cdbec6 100644
--- a/nixos/modules/tasks/encrypted-devices.nix
+++ b/nixos/modules/tasks/encrypted-devices.nix
@@ -5,8 +5,6 @@ with lib;
 let
   fileSystems = config.system.build.fileSystems ++ config.swapDevices;
   encDevs = filter (dev: dev.encrypted.enable) fileSystems;
-  keyedEncDevs = filter (dev: dev.encrypted.keyFile != null) encDevs;
-  keylessEncDevs = filter (dev: dev.encrypted.keyFile == null) encDevs;
   anyEncrypted =
     foldr (j: v: v || j.encrypted.enable) false encDevs;
 
@@ -74,14 +72,10 @@ in
         devices =
           builtins.listToAttrs (map (dev: {
             name = dev.encrypted.label;
-            value = { device = dev.encrypted.blkDev; };
-          }) keylessEncDevs);
+            value = { inherit (dev.encrypted) keyFile; device = dev.encrypted.blkDev; };
+          }) encDevs);
         forceLuksSupportInInitrd = true;
       };
-      postMountCommands =
-        concatMapStrings (dev:
-          "cryptsetup luksOpen --key-file ${dev.encrypted.keyFile} ${dev.encrypted.blkDev} ${dev.encrypted.label};\n"
-        ) keyedEncDevs;
     };
   };
 }
