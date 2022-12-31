From: "Ming Di Leom" <43627182+curbengh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/i2pd: do not set default ntcp2.port
Date: Sat, 31 Dec 2022 04:17:19 +0000
Message-ID: <208451.patch.c02d1d02f9d5@nixpkgs.nixlore.dev>
In-Reply-To: <208451@nixpkgs.nixlore.dev>
References: <208451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208451/commits/c02d1d02f9d56800f4e98c01dcedaf06af3dfb8c
X-GitHub-Login: curbengh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow upstream update from 2022-08-19 commit
66fcbcae9639a7dc89e711f839877f9207b47eca
---
 nixos/modules/services/networking/i2pd.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
index d29f0eed2c02..933ce4e432d0 100644
--- a/nixos/modules/services/networking/i2pd.nix
+++ b/nixos/modules/services/networking/i2pd.nix
@@ -154,7 +154,8 @@ let
       (sec "ntcp2")
       (boolOpt "enabled" cfg.ntcp2.enable)
       (boolOpt "published" cfg.ntcp2.published)
-      (intOpt "port" cfg.ntcp2.port)
+    ] ++ (optionalNullInt "port" cfg.ntcp2.port)
+      ++ [
       (sec "ssu2")
       (boolOpt "enabled" cfg.ssu2.enable)
       (boolOpt "published" cfg.ssu2.published)
@@ -511,10 +512,11 @@ in
       ntcp2.enable = mkEnableTrueOption "NTCP2";
       ntcp2.published = mkEnableOption (lib.mdDoc "NTCP2 publication");
       ntcp2.port = mkOption {
-        type = types.port;
-        default = 0;
+        type = with types; nullOr port;
+        default = null;
         description = lib.mdDoc ''
-          Port to listen for incoming NTCP2 connections (0=auto).
+          Port to listen for incoming NTCP2 connections.
+          Router defaults to the I2P listen port.
         '';
       };
 
