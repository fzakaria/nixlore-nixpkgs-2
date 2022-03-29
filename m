From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/unbound: implement resolveLocalQueries when not using resolvconf
Date: Tue, 29 Mar 2022 15:39:29 +0000
Message-ID: <166272.patch.1b912af88b7e@nixpkgs.nixlore.dev>
In-Reply-To: <166272@nixpkgs.nixlore.dev>
References: <166272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166272/commits/1b912af88b7e7f0f22a235bedb6f6ce122992383
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds localhost to `networking.nameservers` when resolvconf is disabled
(for example when systemd-resolved is used).
---
 nixos/modules/services/networking/unbound.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
index 87873c8c1e83..c8d237899bd1 100644
--- a/nixos/modules/services/networking/unbound.nix
+++ b/nixos/modules/services/networking/unbound.nix
@@ -208,13 +208,15 @@ in {
       unbound = {};
     };
 
-    networking = mkIf cfg.resolveLocalQueries {
-      resolvconf = {
-        useLocalResolver = mkDefault true;
-      };
-
-      networkmanager.dns = "unbound";
-    };
+    networking = mkIf cfg.resolveLocalQueries (mkMerge [
+      (mkIf config.networking.resolvconf.enable {
+        resolvconf.useLocalResolver = mkDefault true;
+        networkmanager.dns = "unbound";
+      })
+      (mkIf (!config.networking.resolvconf.enable) {
+        nameservers = [ "127.0.0.1" ] ++ optional config.networking.enableIPv6 "::1";
+      })
+    ]);
 
     environment.etc."unbound/unbound.conf".source = confFile;
 
