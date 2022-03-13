From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] nixos: systemd-coredump: use cfg shorthand
Date: Sun, 13 Mar 2022 16:07:36 +0000
Message-ID: <164016.patch.cae8ef12320a@nixpkgs.nixlore.dev>
In-Reply-To: <164016@nixpkgs.nixlore.dev>
References: <164016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164016/commits/cae8ef12320a45e5c630b43c9e1e62279d9a5992
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/coredump.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/coredump.nix b/nixos/modules/system/boot/systemd/coredump.nix
index eb2efeda723d..a437da68c97c 100644
--- a/nixos/modules/system/boot/systemd/coredump.nix
+++ b/nixos/modules/system/boot/systemd/coredump.nix
@@ -3,6 +3,7 @@
 with lib;
 
 let
+  cfg = config.systemd.coredump;
   systemd = config.systemd.package;
 in {
   options = {
@@ -38,7 +39,7 @@ in {
       "systemd/coredump.conf".text =
       ''
         [Coredump]
-        ${config.systemd.coredump.extraConfig}
+        ${cfg.extraConfig}
       '';
 
       # install provided sysctl snippets
@@ -52,6 +53,6 @@ in {
     };
     users.groups.systemd-coredump = {};
 
-    boot.kernel.sysctl."kernel.core_pattern" = mkIf (!config.systemd.coredump.enable) "core";
+    boot.kernel.sysctl."kernel.core_pattern" = mkIf (!cfg.enable) "core";
   };
 }
