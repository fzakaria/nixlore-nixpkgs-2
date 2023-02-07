From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.pgadmin4-standalone: format
Date: Tue, 07 Feb 2023 11:50:29 +0000
Message-ID: <215110.patch.2b63943be410@nixpkgs.nixlore.dev>
In-Reply-To: <215110@nixpkgs.nixlore.dev>
References: <215110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215110/commits/2b63943be41006ae3e656a76670b3b5e718437a3
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 nixos/tests/pgadmin4-standalone.nix | 74 ++++++++++++++---------------
 1 file changed, 37 insertions(+), 37 deletions(-)

diff --git a/nixos/tests/pgadmin4-standalone.nix b/nixos/tests/pgadmin4-standalone.nix
index 5aa17fcb5bb9..30e22d16ddc3 100644
--- a/nixos/tests/pgadmin4-standalone.nix
+++ b/nixos/tests/pgadmin4-standalone.nix
@@ -1,43 +1,43 @@
 import ./make-test-python.nix ({ pkgs, lib, ... }:
-  # This is separate from pgadmin4 since we don't want both running at once
-
-  {
-    name = "pgadmin4-standalone";
-    meta.maintainers = with lib.maintainers; [ mkg20001 ];
-
-    nodes.machine = { pkgs, ... }: {
-      environment.systemPackages = with pkgs; [
-        curl
+# This is separate from pgadmin4 since we don't want both running at once
+
+{
+  name = "pgadmin4-standalone";
+  meta.maintainers = with lib.maintainers; [ mkg20001 ];
+
+  nodes.machine = { pkgs, ... }: {
+    environment.systemPackages = with pkgs; [
+      curl
+    ];
+
+    services.postgresql = {
+      enable = true;
+
+      authentication = ''
+        host    all             all             localhost               trust
+      '';
+
+      ensureUsers = [
+        {
+          name = "postgres";
+          ensurePermissions = {
+            "DATABASE \"postgres\"" = "ALL PRIVILEGES";
+          };
+        }
       ];
+    };
 
-      services.postgresql = {
-        enable = true;
-
-        authentication = ''
-          host    all             all             localhost               trust
-        '';
-
-        ensureUsers = [
-          {
-            name = "postgres";
-            ensurePermissions = {
-              "DATABASE \"postgres\"" = "ALL PRIVILEGES";
-            };
-          }
-        ];
-      };
-
-      services.pgadmin = {
-        enable = true;
-        initialEmail = "bruh@localhost.de";
-        initialPasswordFile = pkgs.writeText "pw" "bruh2012!";
-      };
+    services.pgadmin = {
+      enable = true;
+      initialEmail = "bruh@localhost.de";
+      initialPasswordFile = pkgs.writeText "pw" "bruh2012!";
     };
+  };
 
-    testScript = ''
-      machine.wait_for_unit("postgresql")
-      machine.wait_for_unit("pgadmin")
+  testScript = ''
+    machine.wait_for_unit("postgresql")
+    machine.wait_for_unit("pgadmin")
 
-      machine.wait_until_succeeds("curl -s localhost:5050")
-    '';
-  })
+    machine.wait_until_succeeds("curl -s localhost:5050")
+  '';
+})
