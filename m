From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/shiori: use own content server
Date: Sun, 03 Jul 2022 18:33:53 +0000
Message-ID: <180034.patch.d66f0d85a503@nixpkgs.nixlore.dev>
In-Reply-To: <180034@nixpkgs.nixlore.dev>
References: <180034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180034/commits/d66f0d85a503b799f1f1ccda5fed55dcc5c6ef32
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shiori currently segfaults when name resolution is not available, so we
provide our own host
---
 nixos/tests/shiori.nix | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/shiori.nix b/nixos/tests/shiori.nix
index d0f68b903f8c..70b37b6ca158 100644
--- a/nixos/tests/shiori.nix
+++ b/nixos/tests/shiori.nix
@@ -8,6 +8,21 @@ import ./make-test-python.nix ({ pkgs, lib, ...}:
     { ... }:
     { services.shiori.enable = true; };
 
+  nodes.content_server =
+    { ... }:
+    {
+      services.nginx = {
+        enable = true;
+        virtualHosts."content_server".locations."/".root = pkgs.writeTextDir "index.html" ''
+          <!DOCTYPE html>
+          <title>Example Bookmark</title>
+          <p>Hello, world!</p>
+        '';
+      };
+
+      networking.firewall.allowedTCPPorts = [ 80 ];
+    };
+
   testScript = let
     authJSON = pkgs.writeText "auth.json" (builtins.toJSON {
       username = "shiori";
@@ -16,7 +31,7 @@ import ./make-test-python.nix ({ pkgs, lib, ...}:
     });
 
   insertBookmark = {
-    url = "http://example.org";
+    url = "http://content_server/";
     title = "Example Bookmark";
   };
 
@@ -24,11 +39,16 @@ import ./make-test-python.nix ({ pkgs, lib, ...}:
   in ''
     import json
 
+    start_all()
+
     machine.wait_for_unit("shiori.service")
     machine.wait_for_open_port(8080)
     machine.succeed("curl --fail http://localhost:8080/")
     machine.succeed("curl --fail --location http://localhost:8080/ | grep -i shiori")
 
+    content_server.wait_for_open_port(80)
+    machine.succeed("curl --fail http://content_server/")
+
     with subtest("login"):
         auth_json = machine.succeed(
             "curl --fail --location http://localhost:8080/api/login "
