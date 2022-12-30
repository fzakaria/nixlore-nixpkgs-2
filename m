From: "David Anderson" <dave@natulte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fwupd: allow customization of uefi_capsule.conf.
Date: Fri, 30 Dec 2022 08:12:55 +0000
Message-ID: <208326.patch.be04ea8b0228@nixpkgs.nixlore.dev>
In-Reply-To: <208326@nixpkgs.nixlore.dev>
References: <208326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208326/commits/be04ea8b02284d28498ada207fb8ad5d293cda8d
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Anderson <dave@natulte.net>
---
 nixos/modules/services/hardware/fwupd.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/hardware/fwupd.nix b/nixos/modules/services/hardware/fwupd.nix
index 8d7651f97c39..4de2a5faa27f 100644
--- a/nixos/modules/services/hardware/fwupd.nix
+++ b/nixos/modules/services/hardware/fwupd.nix
@@ -19,10 +19,11 @@ let
       };
     };
     "fwupd/uefi_capsule.conf" = {
-      source = pkgs.writeText "uefi_capsule.conf" ''
-        [uefi_capsule]
-        OverrideESPMountPoint=${config.boot.loader.efi.efiSysMountPoint}
-      '';
+      source = format.generate "uefi_capsule.conf" {
+        uefi_capsule = {
+          OverrideESPMountPoint = config.boot.loader.efi.efiSysMountPoint;
+        } // cfg.uefiCapsuleSettings;
+      };
     };
   };
 
@@ -134,6 +135,12 @@ in {
           Configurations for the fwupd daemon.
         '';
       };
+
+      uefiCapsuleSettings = mkOption {
+        type = format.type.nestedTypes.elemType;
+        default = {};
+        description = lib.mdDoc "Settings for uefi_capsule.conf";
+      };
     };
   };
 
