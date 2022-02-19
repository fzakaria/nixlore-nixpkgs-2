From: "boogewooge" <56923667+boogewooge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/matrix-conduit: add turnserver settings
Date: Sat, 19 Feb 2022 18:40:19 +0000
Message-ID: <160934.patch.ac5d8d345dbe@nixpkgs.nixlore.dev>
In-Reply-To: <160934@nixpkgs.nixlore.dev>
References: <160934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160934/commits/ac5d8d345dbe70b4d177cd8b3ac3982d4ad4d058
X-GitHub-Login: boogewooge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The turnserver settings of the conduit configuration are missing, see https://gitlab.com/famedly/conduit/-/blob/next/TURN.md.

This adds them.
---
 .../modules/services/misc/matrix-conduit.nix  | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/nixos/modules/services/misc/matrix-conduit.nix b/nixos/modules/services/misc/matrix-conduit.nix
index 108f64de7aa9..b272fc10f4a0 100644
--- a/nixos/modules/services/misc/matrix-conduit.nix
+++ b/nixos/modules/services/misc/matrix-conduit.nix
@@ -95,6 +95,29 @@ in
                 instance will require manual migration of data.
               '';
             };
+            global.turn_uris = mkOption {
+              type = types.listOf types.str;
+              example = [ "turn:your.turn.url?transport=udp" "turn:your.turn.url?transport=tcp" ];
+              description = "`your.turn.url` has to match the REALM setting of your Coturn as well as `transport`.";
+            };
+            global.turn_secret = mkOption {
+              type = types.str;
+              description = "static-auth-secret of your turnserver.";
+            };
+            global.turn_username = mkOption {
+              type = types.str;
+              description = ''
+                If you have your TURN server configured to use a username and password, you can provide these instead of `turn_secret`.
+                Don't set `turn_secret` if you set this!
+              '';
+            };
+            global.turn_password = mkOption {
+              type = types.str;
+              description = ''
+                If you have your TURN server configured to use a username and password, you can provide these instead of `turn_secret`.
+                Don't set `turn_secret` if you set this!
+              '';
+            };
           };
         };
         default = {};
