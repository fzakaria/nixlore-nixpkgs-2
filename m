From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Add service definition: lotide
Date: Wed, 23 Dec 2020 23:52:29 +0000
Message-ID: <107505.patch.328d1b0dd57d@nixpkgs.nixlore.dev>
In-Reply-To: <107505@nixpkgs.nixlore.dev>
References: <107505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107505/commits/328d1b0dd57d1fd35dc89205d21dec8fe207ffbc
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 nixos/modules/module-list.nix              |  1 +
 nixos/modules/services/web-apps/lotide.nix | 99 ++++++++++++++++++++++
 2 files changed, 100 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/lotide.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 30fdde780098..f8d925a3d263 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -887,6 +887,7 @@
   ./services/web-apps/jitsi-meet.nix
   ./services/web-apps/keycloak.nix
   ./services/web-apps/limesurvey.nix
+  ./services/web-apps/lotide.nix
   ./services/web-apps/mattermost.nix
   ./services/web-apps/mediawiki.nix
   ./services/web-apps/miniflux.nix
diff --git a/nixos/modules/services/web-apps/lotide.nix b/nixos/modules/services/web-apps/lotide.nix
new file mode 100644
index 000000000000..c8c15e7871f5
--- /dev/null
+++ b/nixos/modules/services/web-apps/lotide.nix
@@ -0,0 +1,99 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.lotide;
+in
+{
+  options.services.lotide = {
+    enable = mkEnableOption "the lotide service";
+
+    databaseUrl = mkOption {
+      default = null;
+      type = types.str;
+      description = "Credentials for database connection.";
+      example = "postgresql://user:passwort@somehost:5432/databasename";
+    };
+
+    hostUrlActivityPub = mkOption {
+      default = null;
+      type = types.str;
+      description = "If using the recommended proxy setup, set this to your root address.";
+      example = "https://example.com";
+    };
+
+    hostUrlAPI = mkOption {
+      default = null;
+      type = types.str;
+      description = "URL for API.";
+
+      example = "https://example.com/api";
+    };
+
+    apubProxyRewrites= mkOption {
+      default = false;
+      type = types.bool;
+      description = "Set to `true` to make signatures work with the proxy setup.";
+    };
+
+    allowForwarded = mkOption {
+      default = null;
+      type = types.str;
+      description = "Set to true to make ratelimiting work with the proxy setup.";
+    };
+
+    smtpUrl = mkOption {
+      default = null;
+      type = types.str;
+      description = "URL used to access SMTP server, required for sending email.";
+
+      example = "smtps://username:password@smtp.example.com";
+    };
+
+    smtpFrom = mkOption {
+      default = null;
+      type = types.str;
+      description = "From value used in sent emails, required for sending email.";
+    };
+
+    mediaLocation = mkOption {
+      default = null;
+      type = types.str;
+      description = ''
+        Directory on disk used for storing uploaded images. If not set, image uploads will be disabled.
+        Must be created before this service is started.
+      '';
+
+      example = "/var/lotide/imgs";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.lotide = {
+      description = "lotide Service";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "networking.target" ];
+      environment = {
+        DATABASE_URL         = cfg.databaseUrl;
+        HOST_URL_ACTIVITYPUB = cfg.hostUrlActivityPub;
+        HOST_URL_API         = cfg.hostUrlAPI;
+        SMTP_URL             = cfg.smtpUrl;
+        SMTP_FROM            = cfg.smtpFrom;
+        MEDIA_LOCATION       = cfg.mediaLocation;
+      }
+      // lib.optional cfg.apubProxyRewrites { APUB_PROXY_REWRITES = "true"; }
+      // lib.optional cfg.allowForwarded    { ALLOW_FORWARDED     = "true"; }
+      ;
+      serviceConfig = {
+        DynamicUser = true;
+        ExecStart = "${pkgs.lotide}/bin/lotide";
+        PrivateTmp = true;
+        Restart = "always";
+        StateDirectory = "lotide";
+        WorkingDirectory = "%S/lotide";
+      };
+    };
+  };
+}
+
