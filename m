From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add options for swap discarding (TRIM)
Date: Sun, 10 Jan 2021 14:07:19 +0000
Message-ID: <108948.patch.b22773b26f5d@nixpkgs.nixlore.dev>
In-Reply-To: <108948@nixpkgs.nixlore.dev>
References: <108948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108948/commits/b22773b26f5dd7ea2ad2d1ae3e592ad2f811f496
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/swap.nix             | 10 +++++++++-
 nixos/modules/tasks/encrypted-devices.nix | 10 ++++++++--
 nixos/modules/tasks/filesystems.nix       |  2 +-
 3 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
index 4bb66e9b5144..f7f3f16f2ca6 100644
--- a/nixos/modules/config/swap.nix
+++ b/nixos/modules/config/swap.nix
@@ -124,6 +124,14 @@ let
         internal = true;
       };
 
+      discard = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Use swapon -d, and if randomEncryption, make the encrypted mapping with --allow-discards.
+          If you use encrypted.enable, add also encrypted.allowDiscards.
+        '';
+      };
     };
 
     config = rec {
@@ -204,7 +212,7 @@ in
                   fi
                 ''}
                 ${optionalString sw.randomEncryption.enable ''
-                  cryptsetup plainOpen -c ${sw.randomEncryption.cipher} -d ${sw.randomEncryption.source} ${sw.device} ${sw.deviceName}
+                  cryptsetup plainOpen -c ${sw.randomEncryption.cipher} -d ${sw.randomEncryption.source} ${sw.device} ${optionalString sw.discard "--allow-discards"} ${sw.deviceName}
                   mkswap ${sw.realDevice}
                 ''}
               '';
diff --git a/nixos/modules/tasks/encrypted-devices.nix b/nixos/modules/tasks/encrypted-devices.nix
index dd337de98698..8e0a520fe010 100644
--- a/nixos/modules/tasks/encrypted-devices.nix
+++ b/nixos/modules/tasks/encrypted-devices.nix
@@ -46,6 +46,12 @@ let
           so the keyfile path should usually start with "/mnt-root/".
         '';
       };
+
+      allowDiscards = mkOption {
+        default = false;
+        type = types.bool;
+        description = "cryptsetup argument --allow-discard on open";
+      };
     };
   };
 in
@@ -74,13 +80,13 @@ in
         devices =
           builtins.listToAttrs (map (dev: {
             name = dev.encrypted.label;
-            value = { device = dev.encrypted.blkDev; };
+            value = { device = dev.encrypted.blkDev; inherit (dev.encrypted) allowDiscards; };
           }) keylessEncDevs);
         forceLuksSupportInInitrd = true;
       };
       postMountCommands =
         concatMapStrings (dev:
-          "cryptsetup luksOpen --key-file ${dev.encrypted.keyFile} ${dev.encrypted.blkDev} ${dev.encrypted.label};\n"
+          "cryptsetup luksOpen --key-file ${dev.encrypted.keyFile} ${dev.encrypted.blkDev} ${dev.encrypted.label} ${optionalString dev.encrypted.allowDiscards "--allow-discards"};\n"
         ) keyedEncDevs;
     };
   };
diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index a055072f9c96..b0a9bde73ee6 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -261,7 +261,7 @@ in
 
         # Swap devices.
         ${flip concatMapStrings config.swapDevices (sw:
-            "${sw.realDevice} none swap${prioOption sw.priority}\n"
+            "${sw.realDevice} none swap${prioOption sw.priority} ${optionalString sw.discard "discard"}\n"
         )}
       '';
 
