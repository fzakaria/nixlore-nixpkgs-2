From: "Christian Roeder" <christian.roeder@torac.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/keycloak: fix missing quotes for admin password
Date: Sat, 08 Oct 2022 21:48:07 +0000
Message-ID: <195142.patch.e06e8383f117@nixpkgs.nixlore.dev>
In-Reply-To: <195142@nixpkgs.nixlore.dev>
References: <195142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195142/commits/e06e8383f117b831545138e197703bc4822ebe7f
X-GitHub-Login: red-hood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, adjust test passwords to include special characters.
---
 nixos/modules/services/web-apps/keycloak.nix | 8 +++++---
 nixos/tests/keycloak.nix                     | 4 ++--
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
index da53d4ea76f4..de15bac9b74b 100644
--- a/nixos/modules/services/web-apps/keycloak.nix
+++ b/nixos/modules/services/web-apps/keycloak.nix
@@ -242,6 +242,7 @@ in
           apply = assertStringPath "passwordFile";
           description = lib.mdDoc ''
             The path to a file containing the database password.
+            The password must not contain single quotes.
           '';
         };
       };
@@ -259,8 +260,9 @@ in
         type = str;
         default = "changeme";
         description = lib.mdDoc ''
-          Initial password set for the `admin`
-          user. The password is not stored safely and should be changed
+          Initial password set for the `admin` user.
+          The password must not contain single quotes.
+          The password is not stored safely and should be changed
           immediately in the admin panel.
         '';
       };
@@ -637,7 +639,7 @@ in
               cp $CREDENTIALS_DIRECTORY/ssl_{cert,key} /run/keycloak/ssl/
             '' + ''
               export KEYCLOAK_ADMIN=admin
-              export KEYCLOAK_ADMIN_PASSWORD=${cfg.initialAdminPassword}
+              export KEYCLOAK_ADMIN_PASSWORD='${cfg.initialAdminPassword}'
               kc.sh start --optimized
             '';
           };
diff --git a/nixos/tests/keycloak.nix b/nixos/tests/keycloak.nix
index 6ce136330d43..3cf6ec62d10b 100644
--- a/nixos/tests/keycloak.nix
+++ b/nixos/tests/keycloak.nix
@@ -5,7 +5,7 @@
 let
   certs = import ./common/acme/server/snakeoil-certs.nix;
   frontendUrl = "https://${certs.domain}";
-  initialAdminPassword = "h4IhoJFnt2iQIR9";
+  initialAdminPassword = "h4IhoJFnt2>iQIR9";
 
   keycloakTest = import ./make-test-python.nix (
     { pkgs, databaseType, ... }:
@@ -37,7 +37,7 @@ let
               type = databaseType;
               username = "bogus";
               name = "also bogus";
-              passwordFile = "${pkgs.writeText "dbPassword" "wzf6vOCbPp6cqTH"}";
+              passwordFile = "${pkgs.writeText "dbPassword" "wzf6vOC>bPp6cqTH"}";
             };
             plugins = with config.services.keycloak.package.plugins; [
               keycloak-discord
