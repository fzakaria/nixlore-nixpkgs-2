From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/jitsi: Add issuer and audience options
Date: Mon, 26 Dec 2022 23:54:37 +0000
Message-ID: <207886.patch.b36e6b46319f@nixpkgs.nixlore.dev>
In-Reply-To: <207886@nixpkgs.nixlore.dev>
References: <207886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207886/commits/b36e6b46319fb7d6ffbc0ed1f4bc5dbb0401c8a4
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-apps/jitsi-meet.nix  | 28 ++++++++++++++++---
 nixos/tests/jitsi-meet.nix                    | 14 ++++++----
 2 files changed, 32 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
index 333d47de4c3e..710c15029fdd 100644
--- a/nixos/modules/services/web-apps/jitsi-meet.nix
+++ b/nixos/modules/services/web-apps/jitsi-meet.nix
@@ -67,13 +67,27 @@ in
         '';
       };
       appId = mkOption {
-        type = str;
-        default = "jitsi";
+        type = nullOr str;
+        default = null;
         example = "my-jwt-issuer.example.com";
         description = lib.mdDoc ''
           The application ID issuing JWTs.
         '';
       };
+      issuer = mkOption {
+        type = nullOr str;
+        default = null;
+        description = lib.mdDoc ''
+          Set to the desired JWT issuer if you want Prosody to verify the JWT issuers too.
+        '';
+      };
+      audience = mkOption {
+        type = nullOr str;
+        default = null;
+        description = lib.mdDoc ''
+          Set to the desired JWT audience if you want Prosody to verify the JWT audiences too.
+        '';
+      };
       secretFile = mkOption {
         type = nullOr (either string (either package path));
         default = null;
@@ -271,9 +285,15 @@ in
           '')
           (mkIf cfg.jwt.enable ''
             allow_empty_token = false
+          '')
+          (mkIf (cfg.jwt.issuer != null || cfg.jwt.audience != null) ''
             enable_domain_verification = true
-            asap_accepted_audiences = { "${cfg.hostName}" }
-            asap_accepted_issuers = { "${cfg.jwt.appId}" }
+          '')
+          (mkIf (cfg.jwt.issuer != null) ''
+            asap_accepted_issuers = { "${cfg.jwt.issuer}" }
+          '')
+          (mkIf (cfg.jwt.audience != null) ''
+            asap_accepted_audiences = { "${cfg.jwt.audience}" }
           '')
         ];
         ssl = {
diff --git a/nixos/tests/jitsi-meet.nix b/nixos/tests/jitsi-meet.nix
index 73f58961ad88..4ee98bf870fc 100644
--- a/nixos/tests/jitsi-meet.nix
+++ b/nixos/tests/jitsi-meet.nix
@@ -32,7 +32,9 @@ import ./make-test-python.nix ({ pkgs, ... }: {
         hostName = "jwtserver";
         jwt = {
           enable = true;
-          appId = "nixos";
+          appId = "jwtserver";
+          issuer = "nixos";
+          audience = "nixos";
           secretFile = pkgs.writeText "jitsi-test-jwt" "b+bXFmEL3eIax/vjaHvcoDgQPcat8iF59QU6yq4Sb2niTXGg";
         };
       };
@@ -107,7 +109,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
                 sleep 1
                 echo '<auth mechanism="ANONYMOUS" xmlns="urn:ietf:params:xml:ns:xmpp-sasl"/>'
                 sleep 1
-            ) | websocat --insecure --text -H='Sec-Websocket-Protocol: xmpp' 'wss://jwtserver/xmpp-websocket?room=NixOSRules&token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJuaXhvcyIsImlhdCI6MTY3MjEwNDMxNSwiZXhwIjo0MTAyNDQ0ODAwLCJhdWQiOiJqd3RzZXJ2ZXIiLCJzdWIiOiJqd3RzZXJ2ZXIiLCJyb29tIjoiTml4T1NSdWxlcyJ9.3W07cCH6G17JPLF6FGyj5ENqOLqCEsIiGkCCwjzQJIc'
+            ) | websocat --insecure --text -H='Sec-Websocket-Protocol: xmpp' 'wss://jwtserver/xmpp-websocket?room=NixOSRules&token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJuaXhvcyIsImlhdCI6MTY3MjEyMjI2MCwiZXhwIjo0MTAyNDQ0ODAwLCJhdWQiOiJuaXhvcyIsInN1YiI6Imp3dHNlcnZlciIsInJvb20iOiJOaXhPU1J1bGVzIn0.Jtyu7iaDMlzRtkqLOz8qnXnF9Gj_Kbvr8RHmh5iviFc'
         """
     )
     assert '<failure' not in succeeded_auth
@@ -121,7 +123,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
                 sleep 1
                 echo '<auth mechanism="ANONYMOUS" xmlns="urn:ietf:params:xml:ns:xmpp-sasl"/>'
                 sleep 1
-            ) | websocat --insecure --text -H='Sec-Websocket-Protocol: xmpp' 'wss://jwtserver/xmpp-websocket?room=NixOSRules&token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJuaXhvcyIsImlhdCI6MTY3MjA5Mjg4MiwiZXhwIjo0MTAyNDQ0ODAwLCJhdWQiOiJqd3RzZXJ2ZXIiLCJzdWIiOiJqd3RzZXJ2ZXIiLCJyb29tIjoiTml4T1NSdWxlcyJ9.5jCwXMFkSQ-X7mkTIpiuezFEOKYL00sr4Su2JY9_P7Q'
+            ) | websocat --insecure --text -H='Sec-Websocket-Protocol: xmpp' 'wss://jwtserver/xmpp-websocket?room=NixOSRules&token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJuaXhvcyIsImlhdCI6MTY3MjEyMjI2MCwiZXhwIjo0MTAyNDQ0ODAwLCJhdWQiOiJuaXhvcyIsInN1YiI6Imp3dHNlcnZlciIsInJvb20iOiJOaXhPU1J1bGVzIn0.Vd1WKCytwa2fmqY0iDMv_vTaZaY1rzm_C8HJKWLUvgw'
         """
     )
     assert '<success' not in failed_auth
@@ -136,13 +138,13 @@ import ./make-test-python.nix ({ pkgs, ... }: {
                 sleep 1
                 echo '<auth mechanism="ANONYMOUS" xmlns="urn:ietf:params:xml:ns:xmpp-sasl"/>'
                 sleep 1
-            ) | websocat --insecure --text -H='Sec-Websocket-Protocol: xmpp' 'wss://jwtserver/xmpp-websocket?room=NixOSRules&token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJiYWRpc3N1ZXIiLCJpYXQiOjE2NzIxMDQzMTUsImV4cCI6NDEwMjQ0NDgwMCwiYXVkIjoiand0c2VydmVyIiwic3ViIjoiand0c2VydmVyIiwicm9vbSI6Ik5peE9TUnVsZXMifQ.6bAuaufVKNoqzo8h4MwxC_RLIEyVcR1XPgxY24wJP4I'
+            ) | websocat --insecure --text -H='Sec-Websocket-Protocol: xmpp' 'wss://jwtserver/xmpp-websocket?room=NixOSRules&token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJiYWRpc3N1ZXIiLCJpYXQiOjE2NzIxMjIyNjAsImV4cCI6NDEwMjQ0NDgwMCwiYXVkIjoibml4b3MiLCJzdWIiOiJqd3RzZXJ2ZXIiLCJyb29tIjoiTml4T1NSdWxlcyJ9.yCQ77krJB15WIkFWe5p-opvMAez6G-dQ9hs6R9xzCt0'
         """
     )
     assert '<success' not in failed_auth
     assert '<failure' in failed_auth
 
-    # This JWT was generated using the correct server secret but the wrong subject and audience (notjwtserver instead of jwtserver). Make sure it's rejected.
+    # This JWT was generated using the correct server secret but the wrong subject and audience (badsubject/badaudience). Make sure it's rejected.
     failed_auth = client.wait_until_succeeds(
         """
             (
@@ -150,7 +152,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
                 sleep 1
                 echo '<auth mechanism="ANONYMOUS" xmlns="urn:ietf:params:xml:ns:xmpp-sasl"/>'
                 sleep 1
-            ) | websocat --insecure --text -H='Sec-Websocket-Protocol: xmpp' 'wss://jwtserver/xmpp-websocket?room=NixOSRules&token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJuaXhvcyIsImlhdCI6MTY3MjEwNDMxNSwiZXhwIjo0MTAyNDQ0ODAwLCJhdWQiOiJub3Rqd3RzZXJ2ZXIiLCJzdWIiOiJub3Rqd3RzZXJ2ZXIiLCJyb29tIjoiTml4T1NSdWxlcyJ9.VPgBYcztngG2tj7e5Dt9lZMzxAExWmHONvs8YGUA0b8'
+            ) | websocat --insecure --text -H='Sec-Websocket-Protocol: xmpp' 'wss://jwtserver/xmpp-websocket?room=NixOSRules&token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJuaXhvcyIsImlhdCI6MTY3MjEyMjI2MCwiZXhwIjo0MTAyNDQ0ODAwLCJhdWQiOiJiYWRhdWRpZW5jZSIsInN1YiI6ImJhZHN1YmplY3QiLCJyb29tIjoiTml4T1NSdWxlcyJ9.hyiz6iQasQFmqnMbCuvqFiaVl6YARtxseX1-RoiyqQo'
         """
     )
     assert '<success' not in failed_auth
