From: "Valentin Conrad" <nivadis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] update nextcloud.nix to change log type
Date: Fri, 08 Oct 2021 20:53:23 +0000
Message-ID: <141018.patch.d4b1064312bb@nixpkgs.nixlore.dev>
In-Reply-To: <141018@nixpkgs.nixlore.dev>
References: <141018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141018/commits/d4b1064312bb0166675df6579b573e13ae3e11f1
X-GitHub-Login: nivadis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

enable ability to change logtype for nextcloud
---
 nixos/modules/services/web-apps/nextcloud.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 886e030b80c9..678ea948ad70 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -84,6 +84,11 @@ in {
       default = 2;
       description = "Log level value between 0 (DEBUG) and 4 (FATAL).";
     };
+    logType = mkOption {
+      type = types.str;
+      default = "syslog";
+      description = "log driver used, could be errorlog, file, syslog or systemd";
+    };
     https = mkOption {
       type = types.bool;
       default = false;
@@ -605,7 +610,7 @@ in {
               'datadirectory' => '${cfg.home}/data',
               'skeletondirectory' => '${cfg.skeletonDirectory}',
               ${optionalString cfg.caching.apcu "'memcache.local' => '\\OC\\Memcache\\APCu',"}
-              'log_type' => 'syslog',
+              'log_type' => '${cfg.logType}',
               'log_level' => '${builtins.toString cfg.logLevel}',
               ${optionalString (c.overwriteProtocol != null) "'overwriteprotocol' => '${c.overwriteProtocol}',"}
               ${optionalString (c.dbname != null) "'dbname' => '${c.dbname}',"}
