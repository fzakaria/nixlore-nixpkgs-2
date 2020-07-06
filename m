From: =?utf-8?q?Milan_P=C3=A4ssler?= <mil@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] nixos/jitsi-meet: allow more room names
Date: Mon, 06 Jul 2020 15:24:05 +0000
Message-ID: <92468.patch.5ff05249cfbc@nixpkgs.nixlore.dev>
In-Reply-To: <92468@nixpkgs.nixlore.dev>
References: <92468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92468/commits/5ff05249cfbcea7a31dc008b159371bcef0f613b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-apps/jitsi-meet.nix  | 20 ++++++++-----------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
index d2cdbdc8ba1b..8b601910ba75 100644
--- a/nixos/modules/services/web-apps/jitsi-meet.nix
+++ b/nixos/modules/services/web-apps/jitsi-meet.nix
@@ -277,18 +277,14 @@ in
         enableACME = mkDefault true;
         forceSSL = mkDefault true;
         root = pkgs.jitsi-meet;
-        locations."~ ^/([a-zA-Z0-9=\\?]+)$" = {
-          extraConfig = ''
-            rewrite ^/(.*)$ / break;
-          '';
-        };
-        locations."/" = {
-          index = "index.html";
-          extraConfig = ''
-            ssi on;
-          '';
-        };
-        locations."/http-bind" = {
+        extraConfig = ''
+          ssi on;
+        '';
+        locations."@root_path".extraConfig = ''
+          rewrite ^/(.*)$ / break;
+        '';
+        locations."~ ^/([^/\\?&:'\"]+)$".tryFiles = "$uri @root_path";
+        locations."=/http-bind" = {
           proxyPass = "http://localhost:5280/http-bind";
           extraConfig = ''
             proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
