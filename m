From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/syncplay: extraArgs option
Date: Wed, 08 Mar 2023 03:45:25 +0000
Message-ID: <220096.patch.9af4a83fab1a@nixpkgs.nixlore.dev>
In-Reply-To: <220096@nixpkgs.nixlore.dev>
References: <220096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220096/commits/9af4a83fab1a096b122e79ff26450822762978a6
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows specification of `--isolate-rooms` and other options.

Signed-off-by: benaryorg <binary@benary.org>
---
 nixos/modules/services/networking/syncplay.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/syncplay.nix b/nixos/modules/services/networking/syncplay.nix
index 6622430cf586..d1f0535dd0b2 100644
--- a/nixos/modules/services/networking/syncplay.nix
+++ b/nixos/modules/services/networking/syncplay.nix
@@ -8,7 +8,8 @@ let
   cmdArgs =
     [ "--port" cfg.port ]
     ++ optionals (cfg.salt != null) [ "--salt" cfg.salt ]
-    ++ optionals (cfg.certDir != null) [ "--tls" cfg.certDir ];
+    ++ optionals (cfg.certDir != null) [ "--tls" cfg.certDir ]
+    ++ cfg.extraArgs;
 
 in
 {
@@ -61,6 +62,14 @@ in
         '';
       };
 
+      extraArgs = mkOption {
+        type = types.listOf types.str;
+        default = [ ];
+        description = lib.mdDoc ''
+          Additional arguments to be passed to the service.
+        '';
+      };
+
       user = mkOption {
         type = types.str;
         default = "nobody";
