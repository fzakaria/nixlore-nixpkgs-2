From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Rework description of options
Date: Sun, 10 Jan 2021 14:07:20 +0000
Message-ID: <108948.patch.403c61fc9dad@nixpkgs.nixlore.dev>
In-Reply-To: <108948@nixpkgs.nixlore.dev>
References: <108948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108948/commits/403c61fc9dadecfa2c28ec69e891fc449e83de27
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I copied allowDiscards from luksroot
---
 nixos/modules/config/swap.nix             | 7 +++++--
 nixos/modules/tasks/encrypted-devices.nix | 6 +++++-
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
index f7f3f16f2ca6..b4195565a6a9 100644
--- a/nixos/modules/config/swap.nix
+++ b/nixos/modules/config/swap.nix
@@ -128,8 +128,11 @@ let
         default = false;
         type = types.bool;
         description = ''
-          Use swapon -d, and if randomEncryption, make the encrypted mapping with --allow-discards.
-          If you use encrypted.enable, add also encrypted.allowDiscards.
+          Use swapon -d, and if randomEncryption, make the encrypted mapping
+          with --allow-discards.
+
+          If you use encrypted.enable for this swap device, you should enable
+          there encrypted.allowDiscards.
         '';
       };
     };
diff --git a/nixos/modules/tasks/encrypted-devices.nix b/nixos/modules/tasks/encrypted-devices.nix
index 8e0a520fe010..5d5110ffa09c 100644
--- a/nixos/modules/tasks/encrypted-devices.nix
+++ b/nixos/modules/tasks/encrypted-devices.nix
@@ -50,7 +50,11 @@ let
       allowDiscards = mkOption {
         default = false;
         type = types.bool;
-        description = "cryptsetup argument --allow-discard on open";
+        description = ''
+          Whether to allow TRIM requests to the underlying device. This option
+          has security implications; please read the LUKS documentation before
+          activating it.
+        '';
       };
     };
   };
