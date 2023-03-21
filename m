From: "Sylvain Fankhauser" <sephi@fhtagn.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] nixos/tests/caddy2-etag: use caddy module
Date: Tue, 21 Mar 2023 13:42:02 +0000
Message-ID: <222354.patch.3c6e8cb81731@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354/commits/3c6e8cb817311d6749df33b6a124be2147e5d85f
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/caddy2-etag.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/caddy2-etag.nix b/nixos/tests/caddy2-etag.nix
index ff9181c43f65..65e1a231b3c0 100644
--- a/nixos/tests/caddy2-etag.nix
+++ b/nixos/tests/caddy2-etag.nix
@@ -2,11 +2,12 @@ import ./common/etag {
   name = "caddy2-etag";
 
   serverConfig = { config, pkgs, ... }: {
-    systemd.services.caddy2 = {
-      wantedBy = [ "multi-user.target" ];
-      serviceConfig = {
-        ExecStart = "${pkgs.caddy2}/bin/caddy file-server -listen :80 -root ${config.test-support.etag.root}";
-      };
+    services.caddy = {
+      enable = true;
+      virtualHosts."server:80".extraConfig = ''
+        root * ${config.test-support.etag.root}
+        file_server
+      '';
     };
   };
 }
