From: "Sylvain Fankhauser" <sephi@fhtagn.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] nixos/tests/common/etag: add symlink test
Date: Tue, 21 Mar 2023 13:42:03 +0000
Message-ID: <222354.patch.67c7bb172909@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354/commits/67c7bb1729098bf178506e85efffb5c3692f52dc
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/caddy2-etag.nix         |  5 +++++
 nixos/tests/common/etag/default.nix | 12 ++++++++++++
 nixos/tests/h2o-etag.nix            |  1 +
 nixos/tests/nginx-etag.nix          |  5 ++++-
 4 files changed, 22 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/caddy2-etag.nix b/nixos/tests/caddy2-etag.nix
index 65e1a231b3c0..7b4b77484253 100644
--- a/nixos/tests/caddy2-etag.nix
+++ b/nixos/tests/caddy2-etag.nix
@@ -5,6 +5,11 @@ import ./common/etag {
     services.caddy = {
       enable = true;
       virtualHosts."server:80".extraConfig = ''
+        handle_path /symlink/* {
+          root * ${config.test-support.etag.root}
+          file_server
+        }
+
         root * ${config.test-support.etag.root}
         file_server
       '';
diff --git a/nixos/tests/common/etag/default.nix b/nixos/tests/common/etag/default.nix
index a2ded9ad0e67..29c279940e52 100644
--- a/nixos/tests/common/etag/default.nix
+++ b/nixos/tests/common/etag/default.nix
@@ -20,6 +20,10 @@ import ../../make-test-python.nix {
 
         networking.firewall.allowedTCPPorts = [ 80 ];
 
+        systemd.tmpfiles.rules = [
+          "L+ /var/www 0755 root root - ${config.test-support.etag.root}"
+        ];
+      };
     };
   };
 
@@ -52,5 +56,13 @@ import ../../make-test-python.nix {
         )
         second_etag = check_etag("http://server/index.txt")
         assert first_etag != second_etag, "ETags are the same"
+
+    with subtest("check ETag if serving Nix store paths through symlinks"):
+        first_etag = check_etag("http://server/symlink/index.txt")
+        server.succeed(
+            "${toplevel}/bin/switch-to-configuration test"
+        )
+        second_etag = check_etag("http://server/symlink/index.txt")
+        assert first_etag != second_etag, "ETags are the same"
   '';
 }
diff --git a/nixos/tests/h2o-etag.nix b/nixos/tests/h2o-etag.nix
index c5e46d00ef13..d9fce63a3de8 100644
--- a/nixos/tests/h2o-etag.nix
+++ b/nixos/tests/h2o-etag.nix
@@ -5,6 +5,7 @@ import ./common/etag {
     h2oConfig = pkgs.writeText "h2o.conf" (builtins.toJSON {
       listen.port = 80;
       hosts.server.paths."/"."file.dir" = config.test-support.etag.root;
+      hosts.server.paths."/symlink/"."file.dir" = "/var/www";
     });
   in {
     systemd.services.h2o = {
diff --git a/nixos/tests/nginx-etag.nix b/nixos/tests/nginx-etag.nix
index cfd680cbe6e2..3a579f5f25ae 100644
--- a/nixos/tests/nginx-etag.nix
+++ b/nixos/tests/nginx-etag.nix
@@ -4,7 +4,10 @@ import ./common/etag {
   serverConfig = { config, ... }: {
     services.nginx = {
       enable = true;
-      virtualHosts.server.root = config.test-support.etag.root;
+      virtualHosts.server = {
+        root = config.test-support.etag.root;
+        locations."/symlink/".alias = "/var/www/";
+      };
     };
   };
 }
