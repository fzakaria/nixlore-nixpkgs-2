From: "Sergey Kovalev" <valor@list.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud: add option to configure bulk upload
Date: Wed, 04 Jan 2023 09:30:52 +0000
Message-ID: <209001.patch.8777dd734838@nixpkgs.nixlore.dev>
In-Reply-To: <209001@nixpkgs.nixlore.dev>
References: <209001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209001/commits/8777dd73483851e04443fa97f748aeab1f66def8
X-GitHub-Login: skvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 90801e996817..52d9e73e30db 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -196,6 +196,14 @@ in {
         See the [nextcloud documentation](https://docs.nextcloud.com/server/latest/admin_manual/configuration_server/logging_configuration.html) for details.
       '';
     };
+    bulkUpload = mkOption {
+      type = types.bool;
+      default = false;
+      description = lib.mdDoc ''
+        Enables bulk upload feature.
+        Don't enable because of desktop client bug (see [nextcloud issues](https://github.com/nextcloud/desktop/issues/5094).
+      '';
+    };
     https = mkOption {
       type = types.bool;
       default = false;
@@ -825,6 +833,7 @@ in {
               ${optionalString cfg.caching.apcu "'memcache.local' => '\\OC\\Memcache\\APCu',"}
               'log_type' => '${cfg.logType}',
               'loglevel' => '${builtins.toString cfg.logLevel}',
+              'bulkupload.enabled' => ${boolToString cfg.bulkUpload},
               ${optionalString (c.overwriteProtocol != null) "'overwriteprotocol' => '${c.overwriteProtocol}',"}
               ${optionalString (c.dbname != null) "'dbname' => '${c.dbname}',"}
               ${optionalString (c.dbhost != null) "'dbhost' => '${c.dbhost}',"}
