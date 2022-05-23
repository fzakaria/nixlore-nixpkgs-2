From: "ash lea" <example@thisismyactual.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mastodon: add extraSecrets option
Date: Mon, 23 May 2022 23:06:16 +0000
Message-ID: <174202.patch.faf272160449@nixpkgs.nixlore.dev>
In-Reply-To: <174202@nixpkgs.nixlore.dev>
References: <174202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174202/commits/faf2721604490531a48d29a44fd08cf96ad58bc8
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 03adaadff93d..90360624c9b8 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -418,6 +418,14 @@ in {
         '';
       };
 
+      extraSecrets = lib.mkOption {
+        type = lib.types.attrs;
+        default = {};
+        description = ''
+          Files containing extra secret environment variables to pass to all mastodon services.
+        '';
+      };
+
       automaticMigrations = lib.mkOption {
         type = lib.types.bool;
         default = true;
@@ -463,7 +471,13 @@ in {
         DB_PASS="$(cat ${cfg.database.passwordFile})"
       '' + (if cfg.smtp.authenticate then ''
         SMTP_PASSWORD="$(cat ${cfg.smtp.passwordFile})"
-      '' else "") + ''
+      '' else "") +
+      lib.concatStringsSep "\n" (
+        lib.mapAttrsToList (
+          name: value: ''${name}="$(cat ${value})"''
+        ) cfg.extraSecrets
+      ) + ''
+
         EOF
       '';
       environment = env;
