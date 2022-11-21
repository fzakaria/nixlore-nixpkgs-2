From: =?utf-8?q?Manuel_B=C3=A4renz?= <m.baerenz@sonnen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/mastodon: Automatic db backup service
Date: Mon, 21 Nov 2022 11:05:19 +0000
Message-ID: <202180.patch.ce7ab93f017b@nixpkgs.nixlore.dev>
In-Reply-To: <202180@nixpkgs.nixlore.dev>
References: <202180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202180/commits/ce7ab93f017bf7931a9ffacc695ef556deed508c
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix | 27 ++++++++++++++++++++
 nixos/tests/web-apps/mastodon.nix            |  3 +++
 2 files changed, 30 insertions(+)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 1e9e04dcc055..aa7e2a9c7e9d 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -339,6 +339,29 @@ in {
             {option}`database.user`.
           '';
         };
+
+        automaticBackup = {
+          enable = lib.mkEnableOption (lib.mdDoc "Regularly backup the database.");
+
+          location = lib.mkOption {
+            type = lib.types.path;
+            default = "/var/lib/mastodon/backups";
+            description = lib.mdDoc ''
+              The directory in which to save the backups.
+            '';
+          };
+
+          startAt = lib.mkOption {
+            type = lib.types.str;
+            default = "daily";
+            example = "hourly";
+            description = lib.mdDoc ''
+              How often to create a backup.
+
+              The format is described in {manpage}`systemd.time(7)`.
+            '';
+          };
+        };
       };
 
       smtp = {
@@ -634,6 +657,10 @@ in {
       startAt = cfg.mediaAutoRemove.startAt;
     };
 
+    services.postgresqlBackup = lib.mkIf cfg.database.automaticBackup.enable {
+      inherit (cfg.database.automaticBackup) startAt location;
+    };
+
     services.nginx = lib.mkIf cfg.configureNginx {
       enable = true;
       recommendedProxySettings = true; # required for redirections to work
diff --git a/nixos/tests/web-apps/mastodon.nix b/nixos/tests/web-apps/mastodon.nix
index d3d53dc31946..88fc5fa98a47 100644
--- a/nixos/tests/web-apps/mastodon.nix
+++ b/nixos/tests/web-apps/mastodon.nix
@@ -124,6 +124,9 @@ in
     server.succeed("su - mastodon -s /bin/sh -c 'mastodon-env tootctl ip_blocks remove 192.168.0.0/16'")
     client.succeed("curl --fail https://mastodon.local/about")
 
+    # Ensure backups work
+    server.wait_until_succeeds("[ '$(ls -A /var/lib/mastodon/backups)' ]")
+
     server.shutdown()
     client.shutdown()
   '';
