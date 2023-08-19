From: "Ember Keske" <git@n0emis.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grocy: clear viewcache before start
Date: Sat, 19 Aug 2023 17:55:13 +0000
Message-ID: <250224.patch.0138e327c1e3@nixpkgs.nixlore.dev>
In-Reply-To: <250224@nixpkgs.nixlore.dev>
References: <250224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250224/commits/0138e327c1e3f879c22c54614476514705c04d54
X-GitHub-Login: n0emis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/grocy.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/web-apps/grocy.nix b/nixos/modules/services/web-apps/grocy.nix
index d4b1a892867f..4d1084e295ff 100644
--- a/nixos/modules/services/web-apps/grocy.nix
+++ b/nixos/modules/services/web-apps/grocy.nix
@@ -130,6 +130,16 @@ in {
       };
     };
 
+    # After an update of grocy, the viewcache needs to be deleted. Otherwise grocy will not work
+    # https://github.com/grocy/grocy#how-to-update
+    systemd.services.grocy-setup = {
+      wantedBy = [ "multi-user.target" ];
+      before = [ "phpfpm-grocy.service" ];
+      script = ''
+        rm -rf ${cfg.dataDir}/viewcache/*
+      '';
+    };
+
     services.nginx = {
       enable = true;
       virtualHosts."${cfg.hostName}" = mkMerge [
