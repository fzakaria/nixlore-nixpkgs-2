From: "Valentin Conrad" <nivadis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] logfile defaults to null
Date: Fri, 08 Oct 2021 20:53:26 +0000
Message-ID: <141018.patch.e5e21d765251@nixpkgs.nixlore.dev>
In-Reply-To: <141018@nixpkgs.nixlore.dev>
References: <141018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141018/commits/e5e21d76525189839b38b3f743e304e3a67752bb
X-GitHub-Login: nivadis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index ca48fada5108..84ca9701c7f2 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -90,9 +90,9 @@ in {
       description = "Log driver used for nextcloud logging. Possible options: errorlog, file, syslog or systemd (see https://docs.nextcloud.com/server/latest/admin_manual/configuration_server/logging_configuration.html).";
     };
     logFile = mkOption {
-      type = types.str;
-      default = "nextcloud.log";
-      description = "When logType is file, the file or path where the logfile should be stored. Default is nextcloud.log stored in the datadirectory.";
+      type = types.nullOr types.str;
+      default = null;
+      description = "When logType is file, the file or path where the logfile should be stored.";
     };
     https = mkOption {
       type = types.bool;
@@ -616,7 +616,7 @@ in {
               'skeletondirectory' => '${cfg.skeletonDirectory}',
               ${optionalString cfg.caching.apcu "'memcache.local' => '\\OC\\Memcache\\APCu',"}
               'log_type' => '${cfg.logType}',
-              'logfile' => '${cfg.logFile}',
+              ${optionalString cfg.logFile "'logfile' => '${cfg.logFile}',"}
               'loglevel' => '${builtins.toString cfg.logLevel}',
               ${optionalString (c.overwriteProtocol != null) "'overwriteprotocol' => '${c.overwriteProtocol}',"}
               ${optionalString (c.dbname != null) "'dbname' => '${c.dbname}',"}
