From: "Bruno" <Bruno-Neumann@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Added a new settingsFile option.
Date: Sat, 30 Sep 2023 12:02:55 +0000
Message-ID: <258187.patch.199ae818047f@nixpkgs.nixlore.dev>
In-Reply-To: <258187@nixpkgs.nixlore.dev>
References: <258187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258187/commits/199ae818047f7b2f20270d704c8db2e98d216fa4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/stalwart-mail.nix | 28 +++++++++++++------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
index eb87d9f6f695..300e2417dd13 100644
--- a/nixos/modules/services/mail/stalwart-mail.nix
+++ b/nixos/modules/services/mail/stalwart-mail.nix
@@ -19,8 +19,20 @@ in {
       description = mdDoc ''
         Configuration options for the Stalwart email server.
         See <https://stalw.art/docs/category/configuration> for available options.
+      '';
+    };
 
-        By default, the module is configured to store everything locally.
+    settingsFile = mkOption {
+      type = types.path;
+      default = configFile;
+      defaultText = ''configFormat.generate "stalwart-mail.toml" config.services.stalwart-mail.settings'';
+      description = mdDoc ''
+        The path of the stalwart-mail server settings.toml file.
+        setting this options overrides [](#opt-services.stalwart-mail.settings).
+        ::: {.warning}
+        This file, along with any secret key it contains, will be copied
+        into the world-readable Nix store.
+        :::
       '';
     };
   };
@@ -30,12 +42,12 @@ in {
     services.stalwart-mail.settings = {
       global.tracing.method = mkDefault "stdout";
       global.tracing.level = mkDefault "info";
-      queue.path = mkDefault "${dataDir}/queue";
-      report.path = mkDefault "${dataDir}/reports";
-      store.db.path = mkDefault "${dataDir}/data/index.sqlite3";
-      store.blob.type = mkDefault "local";
-      store.blob.local.path = mkDefault "${dataDir}/data/blobs";
-      resolver.type = mkDefault "system";
+      #queue.path = mkDefault "${dataDir}/queue";
+      #report.path = mkDefault "${dataDir}/reports";
+      #store.db.path = mkDefault "${dataDir}/data/index.sqlite3";
+      #store.blob.type = mkDefault "local";
+      #store.blob.local.path = mkDefault "${dataDir}/data/blobs";
+      #resolver.type = mkDefault "system";
     };
 
     systemd.services.stalwart-mail = {
@@ -48,7 +60,7 @@ in {
 
       serviceConfig = {
         ExecStart =
-          "${cfg.package}/bin/stalwart-mail --config=${configFile}";
+          "${cfg.package}/bin/stalwart-mail --config=${cfg.settingsFile}";
 
         # Base from template resources/systemd/stalwart-mail.service
         Type = "simple";
