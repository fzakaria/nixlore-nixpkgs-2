From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] nixos/invidious: use postgresql ensure options in test
Date: Mon, 18 Sep 2023 20:04:49 +0000
Message-ID: <255961.patch.5639173d7a21@nixpkgs.nixlore.dev>
In-Reply-To: <255961@nixpkgs.nixlore.dev>
References: <255961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255961/commits/5639173d7a2122c1ea3c4c8158cc3e6e75eab580
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/tests/invidious.nix | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/nixos/tests/invidious.nix b/nixos/tests/invidious.nix
index 582d1550fff1..30477f7b20da 100644
--- a/nixos/tests/invidious.nix
+++ b/nixos/tests/invidious.nix
@@ -36,18 +36,21 @@ import ./make-test-python.nix ({ pkgs, ... }: {
           after = [ "postgresql.service" ];
           requires = [ "postgresql.service" ];
         };
-        services.postgresql =
-          let
-            inherit (config.services.invidious.settings.db) dbname user;
-          in
-          {
-            enable = true;
-            initialScript = pkgs.writeText "init-postgres-with-password" ''
-              CREATE USER kemal WITH PASSWORD 'correct horse battery staple';
-              CREATE DATABASE invidious;
-              GRANT ALL PRIVILEGES ON DATABASE invidious TO kemal;
-            '';
-          };
+        services.postgresql = {
+          enable = true;
+          ensureDatabases = [
+            {
+              name = "invidious";
+              owner = "kemal";
+            }
+          ];
+          ensureUsers = [
+            {
+              name = "kemal";
+              passwordFile = pkgs.writeText "kemal-password" "correct horse battery staple";
+            }
+          ];
+        };
       };
     };
   };
