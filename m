From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/jitsi: Verify JWT subject and issuer strictly
Date: Mon, 26 Dec 2022 23:54:36 +0000
Message-ID: <207886.patch.d2f81b044037@nixpkgs.nixlore.dev>
In-Reply-To: <207886@nixpkgs.nixlore.dev>
References: <207886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207886/commits/d2f81b0440374f29575e676d79bb5616b64b32fc
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-apps/jitsi-meet.nix  |  3 ++
 nixos/tests/jitsi-meet.nix                    | 30 ++++++++++++++++++-
 2 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
index b98eb09d1a07..333d47de4c3e 100644
--- a/nixos/modules/services/web-apps/jitsi-meet.nix
+++ b/nixos/modules/services/web-apps/jitsi-meet.nix
@@ -271,6 +271,9 @@ in
           '')
           (mkIf cfg.jwt.enable ''
             allow_empty_token = false
+            enable_domain_verification = true
+            asap_accepted_audiences = { "${cfg.hostName}" }
+            asap_accepted_issuers = { "${cfg.jwt.appId}" }
           '')
         ];
         ssl = {
diff --git a/nixos/tests/jitsi-meet.nix b/nixos/tests/jitsi-meet.nix
index 5bc4ad073fde..73f58961ad88 100644
--- a/nixos/tests/jitsi-meet.nix
+++ b/nixos/tests/jitsi-meet.nix
@@ -107,7 +107,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
                 sleep 1
                 echo '<auth mechanism="ANONYMOUS" xmlns="urn:ietf:params:xml:ns:xmpp-sasl"/>'
                 sleep 1
-            ) | websocat --insecure --text -H='Sec-Websocket-Protocol: xmpp' 'wss://jwtserver/xmpp-websocket?room=NixOSRules&token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJuaXhvcyIsImlhdCI6MTY3MjA5Mjg4MiwiZXhwIjo0MTAyNDQ0ODAwLCJhdWQiOiJqd3RzZXJ2ZXIiLCJzdWIiOiJqd3RzZXJ2ZXIiLCJyb29tIjoiTml4T1NSdWxlcyJ9.N9aCgvP1oOhNiv58EgD39VyNDnSGIkPb8cpFD9cg2mI'
+            ) | websocat --insecure --text -H='Sec-Websocket-Protocol: xmpp' 'wss://jwtserver/xmpp-websocket?room=NixOSRules&token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJuaXhvcyIsImlhdCI6MTY3MjEwNDMxNSwiZXhwIjo0MTAyNDQ0ODAwLCJhdWQiOiJqd3RzZXJ2ZXIiLCJzdWIiOiJqd3RzZXJ2ZXIiLCJyb29tIjoiTml4T1NSdWxlcyJ9.3W07cCH6G17JPLF6FGyj5ENqOLqCEsIiGkCCwjzQJIc'
         """
     )
     assert '<failure' not in succeeded_auth
@@ -127,5 +127,33 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     assert '<success' not in failed_auth
     assert '<failure' in failed_auth
     assert 'Invalid signature' in failed_auth
+
+    # This JWT was generated using the correct server secret but the wrong issuer (badissuer instead of nixos). Make sure it's rejected.
+    failed_auth = client.wait_until_succeeds(
+        """
+            (
+                echo '<open to="jwtserver" version="1.0" xmlns="urn:ietf:params:xml:ns:xmpp-framing"/>'
+                sleep 1
+                echo '<auth mechanism="ANONYMOUS" xmlns="urn:ietf:params:xml:ns:xmpp-sasl"/>'
+                sleep 1
+            ) | websocat --insecure --text -H='Sec-Websocket-Protocol: xmpp' 'wss://jwtserver/xmpp-websocket?room=NixOSRules&token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJiYWRpc3N1ZXIiLCJpYXQiOjE2NzIxMDQzMTUsImV4cCI6NDEwMjQ0NDgwMCwiYXVkIjoiand0c2VydmVyIiwic3ViIjoiand0c2VydmVyIiwicm9vbSI6Ik5peE9TUnVsZXMifQ.6bAuaufVKNoqzo8h4MwxC_RLIEyVcR1XPgxY24wJP4I'
+        """
+    )
+    assert '<success' not in failed_auth
+    assert '<failure' in failed_auth
+
+    # This JWT was generated using the correct server secret but the wrong subject and audience (notjwtserver instead of jwtserver). Make sure it's rejected.
+    failed_auth = client.wait_until_succeeds(
+        """
+            (
+                echo '<open to="jwtserver" version="1.0" xmlns="urn:ietf:params:xml:ns:xmpp-framing"/>'
+                sleep 1
+                echo '<auth mechanism="ANONYMOUS" xmlns="urn:ietf:params:xml:ns:xmpp-sasl"/>'
+                sleep 1
+            ) | websocat --insecure --text -H='Sec-Websocket-Protocol: xmpp' 'wss://jwtserver/xmpp-websocket?room=NixOSRules&token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJuaXhvcyIsImlhdCI6MTY3MjEwNDMxNSwiZXhwIjo0MTAyNDQ0ODAwLCJhdWQiOiJub3Rqd3RzZXJ2ZXIiLCJzdWIiOiJub3Rqd3RzZXJ2ZXIiLCJyb29tIjoiTml4T1NSdWxlcyJ9.VPgBYcztngG2tj7e5Dt9lZMzxAExWmHONvs8YGUA0b8'
+        """
+    )
+    assert '<success' not in failed_auth
+    assert '<failure' in failed_auth
   '';
 })
