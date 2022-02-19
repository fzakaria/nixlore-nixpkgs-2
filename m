From: "Jelle Besseling" <jelle@pingiun.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mastodon: allow webDomain option
Date: Sat, 19 Feb 2022 16:27:22 +0000
Message-ID: <160916.patch.289da081d797@nixpkgs.nixlore.dev>
In-Reply-To: <160916@nixpkgs.nixlore.dev>
References: <160916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160916/commits/289da081d79739815c2844be0faf6fa0ffc539b4
X-GitHub-Login: pingiun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix | 22 +++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 8208c85bfd70..1b2b90bd9582 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -24,6 +24,7 @@ let
     DB_PORT = toString(cfg.database.port);
     DB_NAME = cfg.database.name;
     LOCAL_DOMAIN = cfg.localDomain;
+    WEB_DOMAIN = cfg.webDomain;
     SMTP_SERVER = cfg.smtp.host;
     SMTP_PORT = toString(cfg.smtp.port);
     SMTP_FROM_ADDRESS = cfg.smtp.fromAddress;
@@ -215,6 +216,25 @@ in {
         type = lib.types.str;
       };
 
+      webDomain = lib.mkOption {
+        description = ''
+          You can use this option if you want the Mastodon username domain part to
+          be different from the domain you host Mastodon on.
+
+          For example, you can set <option>localDomain</option> to <code>example.org</code>
+          and <option>webDomain</option> to <code>social.example.org</code>.
+          Then you will be able to use Mastodon on the <code>social.example.org</code> domain,
+          but your username will look like <code>@me@example.org</code>.
+
+          This does require you to setup a <code>/.well-known/webfinger</code> location on
+          your <code>example.org</code> webserver, see: <link xlink:href="https://docs.joinmastodon.org/admin/config/#web-domain">https://docs.joinmastodon.org/admin/config/#web-domain</link>
+        '';
+        example = "social.example.org";
+        default = cfg.localDomain;
+        defaultText = lib.literalExpression "config.services.mastodon.localDomain";
+        type = lib.types.str;
+      };
+
       secretKeyBaseFile = lib.mkOption {
         description = ''
           Path to file containing the secret key base.
@@ -576,7 +596,7 @@ in {
     services.nginx = lib.mkIf cfg.configureNginx {
       enable = true;
       recommendedProxySettings = true; # required for redirections to work
-      virtualHosts."${cfg.localDomain}" = {
+      virtualHosts."${cfg.webDomain}" = {
         root = "${cfg.package}/public/";
         forceSSL = true; # mastodon only supports https
         enableACME = true;
