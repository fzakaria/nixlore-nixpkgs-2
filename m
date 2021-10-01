From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] add networking.addFQDNAndHostnameEntries
Date: Fri, 01 Oct 2021 14:04:38 +0000
Message-ID: <140153.patch.2e5a95bb4b02@nixpkgs.nixlore.dev>
In-Reply-To: <140153@nixpkgs.nixlore.dev>
References: <140153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140153/commits/2e5a95bb4b02086a9a0251c58c662edcb5651e1d
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/networking.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index 8c4eec510e5d..d0d7e3da2202 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -32,6 +32,22 @@ in
       '';
     };
 
+    networking.addFQDNAndHostnameEntries = lib.mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether to add the FQDN and hostname entries to /etc/hosts,
+        mapping FQDN and hostname to 127.0.0.2 and optionally ::1 if
+        IPv6 is enabled.
+
+        Setting this to false prevents DNS entries from being
+        overridden (when FQDN should resolve to the public IP address
+        instead of 127.0.0.1)
+
+        Useful for e.g. `services.zookeeper`.
+      '';
+    };
+
     networking.hostFiles = lib.mkOption {
       type = types.listOf types.path;
       defaultText = lib.literalExample "Hosts from `networking.hosts` and `networking.extraHosts`";
@@ -159,11 +175,11 @@ in
       hostnames = # Note: The FQDN (canonical hostname) has to come first:
         optional (cfg.hostName != "" && cfg.domain != null) "${cfg.hostName}.${cfg.domain}"
         ++ optional (cfg.hostName != "") cfg.hostName; # Then the hostname (without the domain)
-    in {
+    in optionalAttrs cfg.addFQDNAndHostnameEntries ({
       "127.0.0.2" = hostnames;
     } // optionalAttrs cfg.enableIPv6 {
       "::1" = hostnames;
-    };
+    });
 
     networking.hostFiles = let
       # Note: localhostHosts has to appear first in /etc/hosts so that 127.0.0.1
