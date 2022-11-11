From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] feat(mastodon): seperate localDomain from hosting and add webDomain cfg
Date: Fri, 11 Nov 2022 11:12:08 +0000
Message-ID: <200682.patch.d508baae6f12@nixpkgs.nixlore.dev>
In-Reply-To: <200682@nixpkgs.nixlore.dev>
References: <200682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200682/commits/d508baae6f1239b0c645d9bb1e585e48d5f33b4c
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 83890e969909..a5da569a5e6c 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -26,6 +26,7 @@ let
     DB_PORT = toString(cfg.database.port);
     DB_NAME = cfg.database.name;
     LOCAL_DOMAIN = cfg.localDomain;
+    WEB_DOMAIN = cfg.webDomain;
     SMTP_SERVER = cfg.smtp.host;
     SMTP_PORT = toString(cfg.smtp.port);
     SMTP_FROM_ADDRESS = cfg.smtp.fromAddress;
@@ -213,6 +214,12 @@ in {
 
       localDomain = lib.mkOption {
         description = lib.mdDoc "The domain serving your Mastodon instance.";
+        example = "example.org";
+        type = lib.types.str;
+      };
+
+      webDomain = lib.mkOption {
+        description = lib.mdDoc "The web domain serving your Mastodon instance.";
         example = "social.example.org";
         type = lib.types.str;
       };
@@ -637,7 +644,7 @@ in {
     services.nginx = lib.mkIf cfg.configureNginx {
       enable = true;
       recommendedProxySettings = true; # required for redirections to work
-      virtualHosts."${cfg.localDomain}" = {
+      virtualHosts."${cfg.webDomain}" = {
         root = "${cfg.package}/public/";
         forceSSL = true; # mastodon only supports https
         enableACME = true;
