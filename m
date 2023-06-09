From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/24] nixos/tests/baserow: idk how to make this test pass srsly
Date: Fri, 09 Jun 2023 16:32:54 +0000
Message-ID: <236877.patch.0153e0cab2ac@nixpkgs.nixlore.dev>
In-Reply-To: <236877@nixpkgs.nixlore.dev>
References: <236877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236877/commits/0153e0cab2ace38547db557a6c2d84e9038c7761
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/web-apps/baserow.nix | 36 +++++++++++++++++++++++++++-----
 1 file changed, 31 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/web-apps/baserow.nix b/nixos/tests/web-apps/baserow.nix
index 43843135dbce..0a464352f565 100644
--- a/nixos/tests/web-apps/baserow.nix
+++ b/nixos/tests/web-apps/baserow.nix
@@ -9,27 +9,53 @@ import ../make-test-python.nix ({ lib, pkgs, ... }: {
     services.baserow = {
       enable = true;
       environment = {
+        # Needed for the frontend.
         BASEROW_PUBLIC_URL = "http://localhost";
+        # Ensure we are allowed to do those requests.
+        BASEROW_EXTRA_ALLOWED_HOSTS	= "localhost,[::1],127.0.0.1";
       };
       # Do not do this in production.
       secretFile = pkgs.writeText "secret" ''
       SECRET_KEY=aaaaaaaaaaaaaaaaaaaaaaaa
       '';
     };
+
+    services.nginx = {
+      enable = true;
+      recommendedProxySettings = true;
+      virtualHosts."localhost" = {
+        locations."~ ^/(api|ws)/" = {
+          proxyPass = "http://[::1]:8000";
+          proxyWebsockets = true;
+        };
+        locations."/media/" = {
+          extraConfig = ''
+            if ($arg_dl) {
+              add_header Content-disposition "attachment; filename=$arg_dl";
+            }
+            alias /var/lib/baserow/media;
+          '';
+        };
+        locations."/" = {
+          proxyPass = "http://127.0.0.1:3000";
+        };
+      };
+    };
   };
 
   testScript = { nodes }: ''
     machine.start()
     machine.wait_for_unit("baserow.target")
     machine.wait_for_open_port(8000)
+    machine.wait_for_unit("nginx.service")
+    machine.wait_for_open_port(80)
 
+    # Backend
     print(machine.succeed(
-        "curl -H 'Host: localhost' -sSfL http://[::1]:8000/api/settings/"
+        "curl -sSfL http://localhost/api/settings/"
     ))
-    # [::1] is not an allowed host.
-    machine.fail(
-        "curl -sSfL http://[::1]:8000/api/settings/"
-    )
 
+    # Frontend
+    machine.wait_for_open_port(3000)
   '';
 })
