From: "Valentin Conrad" <nivadis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nextcloud: add logfile parameter and fix loglevel variable name
Date: Fri, 08 Oct 2021 20:53:25 +0000
Message-ID: <141018.patch.c0e012da79b4@nixpkgs.nixlore.dev>
In-Reply-To: <141018@nixpkgs.nixlore.dev>
References: <141018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141018/commits/c0e012da79b4d26cf7f1479f0f85d3020da91f8d
X-GitHub-Login: nivadis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 5be181e5b205..ca48fada5108 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -89,6 +89,11 @@ in {
       default = "syslog";
       description = "Log driver used for nextcloud logging. Possible options: errorlog, file, syslog or systemd (see https://docs.nextcloud.com/server/latest/admin_manual/configuration_server/logging_configuration.html).";
     };
+    logFile = mkOption {
+      type = types.str;
+      default = "nextcloud.log";
+      description = "When logType is file, the file or path where the logfile should be stored. Default is nextcloud.log stored in the datadirectory.";
+    };
     https = mkOption {
       type = types.bool;
       default = false;
@@ -611,7 +616,8 @@ in {
               'skeletondirectory' => '${cfg.skeletonDirectory}',
               ${optionalString cfg.caching.apcu "'memcache.local' => '\\OC\\Memcache\\APCu',"}
               'log_type' => '${cfg.logType}',
-              'log_level' => '${builtins.toString cfg.logLevel}',
+              'logfile' => '${cfg.logFile}',
+              'loglevel' => '${builtins.toString cfg.logLevel}',
               ${optionalString (c.overwriteProtocol != null) "'overwriteprotocol' => '${c.overwriteProtocol}',"}
               ${optionalString (c.dbname != null) "'dbname' => '${c.dbname}',"}
               ${optionalString (c.dbhost != null) "'dbhost' => '${c.dbhost}',"}
