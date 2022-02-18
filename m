From: "boogewooge" <56923667+boogewooge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/matrix-conduit: add turnserver settings
Date: Fri, 18 Feb 2022 10:18:54 +0000
Message-ID: <160597.patch.143f7d322ccc@nixpkgs.nixlore.dev>
In-Reply-To: <160597@nixpkgs.nixlore.dev>
References: <160597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160597/commits/143f7d322ccce0a9edaf6266a97d75c924966b64
X-GitHub-Login: boogewooge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The settings for configuring a turnserver are missing from the module options. This adds them.
---
 .../modules/services/misc/matrix-conduit.nix  | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/nixos/modules/services/misc/matrix-conduit.nix b/nixos/modules/services/misc/matrix-conduit.nix
index 108f64de7aa9..ffacf189eb61 100644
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
+                Don't set `turn_secret` in that case.
+              '';
+            };
+            global.turn_password = mkOption {
+              type = types.str;
+              description = ''
+                If you have your TURN server configured to use a username and password, you can provide these instead of `turn_secret`.
+                Don't set `turn_secret` if you set this.
+              '';
+            };
           };
         };
         default = {};
