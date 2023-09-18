From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] nixos/mastodon: use postgresql ensure options in test
Date: Mon, 18 Sep 2023 20:04:47 +0000
Message-ID: <255961.patch.f45cec10a96c@nixpkgs.nixlore.dev>
In-Reply-To: <255961@nixpkgs.nixlore.dev>
References: <255961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255961/commits/f45cec10a96c039c2ff44cd74987e45441ac7557
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../web-apps/mastodon/remote-postgresql.nix   | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/web-apps/mastodon/remote-postgresql.nix b/nixos/tests/web-apps/mastodon/remote-postgresql.nix
index 715477191bfb..7184d395f9b4 100644
--- a/nixos/tests/web-apps/mastodon/remote-postgresql.nix
+++ b/nixos/tests/web-apps/mastodon/remote-postgresql.nix
@@ -33,11 +33,20 @@ in
         authentication = ''
           hostnossl mastodon_local mastodon_test 192.168.2.201/32 md5
         '';
-        initialScript = pkgs.writeText "postgresql_init.sql" ''
-          CREATE ROLE mastodon_test LOGIN PASSWORD 'SoDTZcISc3f1M1LJsRLT';
-          CREATE DATABASE mastodon_local TEMPLATE template0 ENCODING UTF8;
-          GRANT ALL PRIVILEGES ON DATABASE mastodon_local TO mastodon_test;
-        '';
+        ensureDatabases = [
+          {
+            name = "mastodon_local";
+            template = "template0";
+            encoding = "UTF8";
+          }
+        ];
+        ensureUsers = [
+          {
+            name = "mastodon_test";
+            passwordFile = pkgs.writeText "mastodon_test-password" "SoDTZcISc3f1M1LJsRLT";
+            ensureClauses.login = true;
+          }
+        ];
       };
     };
 
