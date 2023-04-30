From: "Florian Engel" <engelflorian@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] Use just one option for git-crypt
Date: Sun, 30 Apr 2023 09:11:45 +0000
Message-ID: <229085.patch.237cab13b815@nixpkgs.nixlore.dev>
In-Reply-To: <229085@nixpkgs.nixlore.dev>
References: <229085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229085/commits/237cab13b81505f899cfa8be28582c040db92c57
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/flake-auto-upgrade.nix | 31 +++++++---------------
 nixos/tests/flake-auto-upgrade.nix         |  5 +---
 2 files changed, 11 insertions(+), 25 deletions(-)

diff --git a/nixos/modules/tasks/flake-auto-upgrade.nix b/nixos/modules/tasks/flake-auto-upgrade.nix
index dcecca4477a3..0bff3c6eb0ef 100644
--- a/nixos/modules/tasks/flake-auto-upgrade.nix
+++ b/nixos/modules/tasks/flake-auto-upgrade.nix
@@ -45,8 +45,10 @@ let
           HOME = "/var/lib/${name}";
         }
       ];
-      path =
-        mkMerge [ (mkIf cfg.gitCrypt.enable [ pkgs.git-crypt ]) [ pkgs.git ] ];
+      path = mkMerge [
+        (mkIf (cfg.gitCryptKeyFile != null) [ pkgs.git-crypt ])
+        [ pkgs.git ]
+      ];
       serviceConfig = mkMerge [
         {
           type = "oneshot";
@@ -76,8 +78,8 @@ let
           cd repo || exit
           ${pkgs.git}/bin/git fetch
         fi
-        ${lib.optionalString cfg.gitCrypt.enable ''
-          ${pkgs.git-crypt}/bin/git-crypt unlock ${cfg.gitCrypt.keyFile}
+        ${lib.optionalString (cfg.gitCryptKeyFile != null) ''
+          ${pkgs.git-crypt}/bin/git-crypt unlock ${cfg.gitCryptKeyFile}
         ''}
         rm -f ./*.log
         if ${pkgs.git}/bin/git checkout ${cfg.updateBranch};
@@ -166,23 +168,10 @@ in {
                 };
               });
             };
-            gitCrypt = mkOption {
-              type = types.nullOr (types.submodule {
-                options = {
-                  enable = mkOption {
-                    default = false;
-                    example = true;
-                    description = (lib.mdDoc "Use git-crypt to decrypt files");
-                    type = types.bool;
-                  };
-                  keyFile = mkOption {
-                    type = types.path;
-                    description =
-                      lib.mdDoc "Path of git-crypt key for decryption";
-                  };
-                };
-              });
-              default = { enable = false; };
+            gitCryptKeyFile = mkOption {
+              default = null;
+              type = types.nullOr types.path;
+              description = lib.mdDoc "Path of git-crypt key for decryption";
             };
             updateBranch = mkOption {
               type = types.str;
diff --git a/nixos/tests/flake-auto-upgrade.nix b/nixos/tests/flake-auto-upgrade.nix
index 413ee6d083ff..86a5a60e3f91 100644
--- a/nixos/tests/flake-auto-upgrade.nix
+++ b/nixos/tests/flake-auto-upgrade.nix
@@ -63,10 +63,7 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
               }
               "attr4"
             ];
-            gitCrypt = {
-              enable = true;
-              keyFile = ./gitCryptKey;
-            };
+            gitCryptKeyFile = ./gitCryptKey;
             failLogInCommitMsg = true;
           };
           ssh = {
