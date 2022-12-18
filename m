From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/keycloak: add realmImportsDirectory config
Date: Sun, 18 Dec 2022 17:46:07 +0000
Message-ID: <206729.patch.9eead0e8cac2@nixpkgs.nixlore.dev>
In-Reply-To: <206729@nixpkgs.nixlore.dev>
References: <206729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206729/commits/9eead0e8cac2b0dd9d823048861e4a65a2b5329d
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/keycloak.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
index d52190a28648..29965c117589 100644
--- a/nixos/modules/services/web-apps/keycloak.nix
+++ b/nixos/modules/services/web-apps/keycloak.nix
@@ -265,6 +265,21 @@ in
         '';
       };
 
+      realmImportsDirectory = mkOption {
+        type = lib.types.nullOr lib.types.path;
+        example = "/run/keycloak/data/import/";
+        default = null;
+        description = lib.mdDoc ''
+          A directory of realm json file configurations.
+
+          Each file in this directory should contain a single realm
+          configuration. Only regular files using the name
+          `{realm-name}-realm.json` are read from this directory,
+          sub-directories are ignored. If a realm already exists in
+          the server, it is overriden.
+        '';
+      };
+
       themes = mkOption {
         type = attrsOf package;
         default = { };
@@ -661,6 +676,9 @@ in
             '' + ''
               export KEYCLOAK_ADMIN=admin
               export KEYCLOAK_ADMIN_PASSWORD=${escapeShellArg cfg.initialAdminPassword}
+            '' + optionalString (cfg.realmImportsDirectory != null) ''
+                kc.sh import --dir ${cfg.realmImportsDirectory} --override true || true
+            '' + ''
               kc.sh start --optimized
             '';
           };
