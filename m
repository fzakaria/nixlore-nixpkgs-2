From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] nixos/keycloak: add plugins option
Date: Sun, 03 Oct 2021 18:27:57 +0000
Message-ID: <140406.patch.891f2053a019@nixpkgs.nixlore.dev>
In-Reply-To: <140406@nixpkgs.nixlore.dev>
References: <140406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140406/commits/891f2053a019c5fa834988e59c9639b4b47545c5
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Kim Lindberger <kim.lindberger@gmail.com>
---
 nixos/modules/services/web-apps/keycloak.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
index df8c7114102f..699c88bc2395 100644
--- a/nixos/modules/services/web-apps/keycloak.nix
+++ b/nixos/modules/services/web-apps/keycloak.nix
@@ -216,6 +216,14 @@ in
       '';
     };
 
+    plugins = lib.mkOption {
+      type = lib.types.listOf lib.types.path;
+      default = [];
+      description = ''
+        Keycloak plugin jar, ear files or derivations with them
+      '';
+    };
+
     initialAdminPassword = lib.mkOption {
       type = lib.types.str;
       default = "changeme";
@@ -675,8 +683,18 @@ in
 
                   umask u=rwx,g=,o=
 
+                  install_plugin() {
+                    if [ -d "$1" ]; then
+                      find "$1" -type f \( -iname \*.ear -o -iname \*.jar \) -exec install -m 0500 -o keycloak -g keycloak "{}" "/run/keycloak/deployments/" \;
+                    else
+                      install -m 0500 -o keycloak -g keycloak "$1" "/run/keycloak/deployments/"
+                    fi
+                  }
+
                   install -T -m 0400 -o keycloak -g keycloak '${cfg.database.passwordFile}' /run/keycloak/secrets/db_password
-                '' + lib.optionalString (cfg.sslCertificate != null && cfg.sslCertificateKey != null) ''
+                '' + lib.optionalString (cfg.plugins != []) (lib.concatStringsSep "\n" (map (pl: "install_plugin ${lib.escapeShellArg pl}") cfg.plugins))
+                + lib.optionalString (cfg.sslCertificate != null && cfg.sslCertificateKey != null) ''
+
                   install -T -m 0400 -o keycloak -g keycloak '${cfg.sslCertificate}' /run/keycloak/secrets/ssl_cert
                   install -T -m 0400 -o keycloak -g keycloak '${cfg.sslCertificateKey}' /run/keycloak/secrets/ssl_key
                 '';
