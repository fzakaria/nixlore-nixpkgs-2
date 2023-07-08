From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/networkd: clarify commonOptions argument
Date: Sat, 08 Jul 2023 00:50:35 +0000
Message-ID: <242158.patch.1e466e662c93@nixpkgs.nixlore.dev>
In-Reply-To: <242158@nixpkgs.nixlore.dev>
References: <242158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242158/commits/1e466e662c938c6278c0e4ee4f265becc18d4bcb
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index ad8c609e1500..4879e549eac0 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -2624,7 +2624,7 @@ let
     value.source = "${cfg.units.${name}.unit}/${name}";
   }) (attrNames cfg.units));
 
-  commonOptions = visible: {
+  commonOptions = { initrd ? false }: let visible = if initrd then "shallow" else true; in {
 
     enable = mkOption {
       default = false;
@@ -2925,8 +2925,8 @@ in
 
 {
   options = {
-    systemd.network = commonOptions true;
-    boot.initrd.systemd.network = commonOptions "shallow";
+    systemd.network = commonOptions {};
+    boot.initrd.systemd.network = commonOptions { initrd = true; };
   };
 
   config = mkMerge [
