From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] nixos/documize: use postgresql ensure options in test
Date: Mon, 18 Sep 2023 20:04:48 +0000
Message-ID: <255961.patch.9749a94a9c28@nixpkgs.nixlore.dev>
In-Reply-To: <255961@nixpkgs.nixlore.dev>
References: <255961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255961/commits/9749a94a9c28aaef2c9d054f0d1613f30fe95109
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/tests/documize.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/documize.nix b/nixos/tests/documize.nix
index 3624c0c56769..d0b6a230d11d 100644
--- a/nixos/tests/documize.nix
+++ b/nixos/tests/documize.nix
@@ -21,10 +21,19 @@ import ./make-test-python.nix ({ pkgs, lib, ...} : {
 
     services.postgresql = {
       enable = true;
-      initialScript = pkgs.writeText "psql-init" ''
-        CREATE ROLE documize WITH LOGIN PASSWORD 'documize';
-        CREATE DATABASE documize WITH OWNER documize;
-      '';
+      ensureDatabases = [
+        {
+          name = "documize";
+          owner = "documize";
+        }
+      ];
+      ensureUsers = [
+        {
+          name = "documize";
+          passwordFile = pkgs.writeText "documize-password" "documize";
+          ensureClauses.login = true;
+        }
+      ];
     };
   };
 
