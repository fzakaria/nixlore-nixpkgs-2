From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] nixos/hedgedoc: use postgresql ensure options in test
Date: Mon, 18 Sep 2023 20:04:50 +0000
Message-ID: <255961.patch.fe75ebb22ed4@nixpkgs.nixlore.dev>
In-Reply-To: <255961@nixpkgs.nixlore.dev>
References: <255961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255961/commits/fe75ebb22ed4f89cb31cca52f3950355b426b702
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/tests/hedgedoc.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/hedgedoc.nix b/nixos/tests/hedgedoc.nix
index 16e0dc14e947..acbdc69b3163 100644
--- a/nixos/tests/hedgedoc.nix
+++ b/nixos/tests/hedgedoc.nix
@@ -35,10 +35,19 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
         };
         postgresql = {
           enable = true;
-          initialScript = pkgs.writeText "pg-init-script.sql" ''
-            CREATE ROLE hedgedoc LOGIN PASSWORD 'snakeoilpassword';
-            CREATE DATABASE hedgedocdb OWNER hedgedoc;
-          '';
+          ensureDatabases = [
+            {
+              name = "hedgedocdb";
+              owner = "hedgedoc";
+            }
+          ];
+          ensureUsers = [
+            {
+              name = "hedgedoc";
+              passwordFile = pkgs.writeText "hedgedoc-password" "snakeoilpassword";
+              ensureClauses.login = true;
+            }
+          ];
         };
       };
     };
