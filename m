From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Link to networking.includeFQDNAndHostnameEntries in zookeeper doc
Date: Fri, 01 Oct 2021 14:04:41 +0000
Message-ID: <140153.patch.ec5c2b22b2a6@nixpkgs.nixlore.dev>
In-Reply-To: <140153@nixpkgs.nixlore.dev>
References: <140153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140153/commits/ec5c2b22b2a6dbf9047f8000f2aa014247dfd2db
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/networking.nix       | 2 --
 nixos/modules/services/misc/zookeeper.nix | 7 ++++++-
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index 447b25476bc2..bf4d69ced53d 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -43,8 +43,6 @@ in
         Setting this to false prevents DNS entries from being
         overridden (when FQDN should resolve to the public IP address
         instead of 127.0.0.1)
-
-        Useful for e.g. `services.zookeeper`.
       '';
     };
 
diff --git a/nixos/modules/services/misc/zookeeper.nix b/nixos/modules/services/misc/zookeeper.nix
index 0e5880983e44..195fdef7d08f 100644
--- a/nixos/modules/services/misc/zookeeper.nix
+++ b/nixos/modules/services/misc/zookeeper.nix
@@ -61,7 +61,12 @@ in {
     };
 
     servers = mkOption {
-      description = "All Zookeeper Servers.";
+      description = ''
+        All Zookeeper Servers.
+
+        Set `networking.includeFQDNAndHostnameEntries` to false to
+        prevent each peer binding on 127.0.0.2
+      '';
       default = "";
       type = types.lines;
       example = ''
