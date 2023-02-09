From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/headscale: Update openidconnect options to be in sync with package
Date: Thu, 09 Feb 2023 04:18:33 +0000
Message-ID: <215438.patch.64f14be23884@nixpkgs.nixlore.dev>
In-Reply-To: <215438@nixpkgs.nixlore.dev>
References: <215438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215438/commits/64f14be23884cef9d64791e8cc97e0b5165e45eb
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/headscale.nix | 58 ++++++++++++++++++-
 1 file changed, 56 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
index 0334c5a00bab..2a96eb019175 100644
--- a/nixos/modules/services/networking/headscale.nix
+++ b/nixos/modules/services/networking/headscale.nix
@@ -264,7 +264,54 @@ in
           '';
         };
 
+        scope = mkOption {
+          type = types.listOf types.str;
+          default = ["openid" "profile" "email"];
+          description = lib.mdDoc ''
+            Scopes used in the OIDC flow.
+          '';
+        };
+
+        extraParams = mkOption {
+          type = types.attrsOf types.str;
+          default = { };
+          description = lib.mdDoc ''
+            Custom query parameters to send with the Authorize Endpoint request
+          '';
+          example = {
+            domain_hint = "example.com";
+          };
+        };
+
+        allowedDomains = mkOption {
+          type = types.listOf types.str;
+          default = [ ];
+          description = lib.mdDoc ''
+            Allowed principal domains. if an authenticated user's domain
+            is not in this list authentication request will be rejected.
+          '';
+          example = [ "example.com" ];
+        };
+
+        allowedUsers = mkOption {
+          type = types.listOf types.str;
+          default = [ ];
+          description = lib.mdDoc ''
+            Users allowed to authenticate even if not in allowedDomains.
+          '';
+          example = [ "alice@example.com" ];
+        };
+
+        stripEmailDomain = mkOption {
+          type = types.bool;
+          default = true;
+          description = lib.mdDoc ''
+            Whether the domain part of the email address should be removed when generating namespaces
+          '';
+        };
+
         domainMap = mkOption {
+          visible = false;
           type = types.attrsOf types.str;
           default = { };
           description = lib.mdDoc ''
@@ -275,7 +322,6 @@ in
             ".*" = "default-namespace";
           };
         };
-
       };
 
       tls = {
@@ -343,10 +389,13 @@ in
 
 
     };
-
   };
   config = mkIf cfg.enable {
 
+    warnings = if (cfg.openIdConnect.domainMap != { })
+      then [ "`services.headscale.openIdConnect.domainMap` has not had any effect since headscale 0.13.0 and will be removed in 23.05"]
+      else [ ];
+
     services.headscale.settings = {
       server_url = mkDefault cfg.serverUrl;
       listen_addr = mkDefault "${cfg.address}:${toString cfg.port}";
@@ -384,6 +433,11 @@ in
       oidc = {
         issuer = mkDefault cfg.openIdConnect.issuer;
         client_id = mkDefault cfg.openIdConnect.clientId;
+        scope = mkDefault cfg.openIdConnect.scope;
+        extra_params = mkDefault cfg.openIdConnect.extraParams;
+        allowed_domains = mkDefault cfg.openIdConnect.allowedDomains;
+        allowed_users = mkDefault cfg.openIdConnect.allowedUsers;
+        strip_email_domain = mkDefault cfg.openIdConnect.stripEmailDomain;
         domain_map = mkDefault cfg.openIdConnect.domainMap;
       };
 
