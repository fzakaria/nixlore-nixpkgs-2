From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] initrd: Support luks with systemd and /etc/crypttab
Date: Wed, 21 Apr 2021 01:45:18 +0000
Message-ID: <120015.patch.cad9847a422f@nixpkgs.nixlore.dev>
In-Reply-To: <120015@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015/commits/cad9847a422f0e1068b797ab3b045b13f851c36a
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index fa14d86e253d..000f0f97a283 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -917,5 +917,17 @@ in
     boot.initrd.postDeviceCommands = commonFunctions + preCommands + concatStrings (mapAttrsToList openCommand postLVM) + postCommands;
 
     environment.systemPackages = [ pkgs.cryptsetup ];
+
+    boot.initrd.emergencyPackages = [ pkgs.cryptsetup ];
+    boot.initrd.objects = [
+      {
+        object = pkgs.writeText "crypttab"
+          (lib.concatMapStringsSep "\n" ({ device, name, ... }: "${name} ${device}")
+            (builtins.attrValues config.boot.initrd.luks.devices));
+        symlink = "/etc/crypttab";
+      }
+      { object = "${config.systemd.package}/lib/systemd/systemd-cryptsetup"; executable = true; }
+    ];
+
   };
 }
