From: "Tavi" <syncopegirl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/services.tinc: Add all generated /etc/ files to reloadTriggers
Date: Sat, 23 Apr 2022 02:58:03 +0000
Message-ID: <169887.patch.fa90a0dc5d9c@nixpkgs.nixlore.dev>
In-Reply-To: <169887@nixpkgs.nixlore.dev>
References: <169887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169887/commits/fa90a0dc5d9c667a602989841b2a86a72e767b32
X-GitHub-Login: tavi-vi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bug fix for issue #66431. Adds all files created as a result of
hostSettings configuration to the created service's reloadTriggers.
---
 nixos/modules/services/networking/tinc.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/tinc.nix b/nixos/modules/services/networking/tinc.nix
index 31731b60d484..e3eaff90587a 100644
--- a/nixos/modules/services/networking/tinc.nix
+++ b/nixos/modules/services/networking/tinc.nix
@@ -349,9 +349,9 @@ in
 
   ###### implementation
 
-  config = mkIf (cfg.networks != { }) {
-
-    environment.etc = foldr (a: b: a // b) { }
+  config = mkIf (cfg.networks != { }) (
+    let
+      etcConfig = foldr (a: b: a // b) { }
       (flip mapAttrsToList cfg.networks (network: data:
         flip mapAttrs' data.hosts (host: text: nameValuePair
           ("tinc/${network}/hosts/${host}")
@@ -366,6 +366,9 @@ in
           };
         }
       ));
+    in {
+
+    environment.etc = etcConfig;
 
     systemd.services = flip mapAttrs' cfg.networks (network: data: nameValuePair
       ("tinc.${network}")
@@ -373,7 +376,7 @@ in
         description = "Tinc Daemon - ${network}";
         wantedBy = [ "multi-user.target" ];
         path = [ data.package ];
-        restartTriggers = [ config.environment.etc."tinc/${network}/tinc.conf".source ];
+        reloadTriggers = [ (builtins.toJSON etcConfig) ];
         serviceConfig = {
           Type = "simple";
           Restart = "always";
@@ -433,7 +436,7 @@ in
     users.groups = flip mapAttrs' cfg.networks (network: _:
       nameValuePair "tinc.${network}" {}
     );
-  };
+  });
 
   meta.maintainers = with maintainers; [ minijackson mic92 ];
 }
