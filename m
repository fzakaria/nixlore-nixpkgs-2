From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] nixos/pgmanage: use postgresql ensure options in test
Date: Mon, 18 Sep 2023 20:04:46 +0000
Message-ID: <255961.patch.9d00a41e00ed@nixpkgs.nixlore.dev>
In-Reply-To: <255961@nixpkgs.nixlore.dev>
References: <255961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255961/commits/9d00a41e00ed90b6eb2251107bd4df49d3ba53af
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/tests/pgmanage.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/pgmanage.nix b/nixos/tests/pgmanage.nix
index 6f8f2f965340..264081492f31 100644
--- a/nixos/tests/pgmanage.nix
+++ b/nixos/tests/pgmanage.nix
@@ -14,9 +14,16 @@ in
       services = {
         postgresql = {
           enable = true;
-          initialScript = pkgs.writeText "pg-init-script" ''
-            CREATE ROLE ${role} SUPERUSER LOGIN PASSWORD '${password}';
-          '';
+          ensureUsers = [
+            {
+              name = role;
+              passwordFile = pkgs.writeText "${role}-password" password;
+              ensureClauses = {
+                superuser = true;
+                login = true;
+              };
+            }
+          ];
         };
         pgmanage = {
           enable = true;
