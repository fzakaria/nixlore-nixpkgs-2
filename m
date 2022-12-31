From: "Ming Di Leom" <43627182+curbengh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/i2pd: add ssu2 options
Date: Sat, 31 Dec 2022 04:17:17 +0000
Message-ID: <208451.patch.c9035ea46b29@nixpkgs.nixlore.dev>
In-Reply-To: <208451@nixpkgs.nixlore.dev>
References: <208451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208451/commits/c9035ea46b29ceff6b7f3752f45c0ecc4eaaca18
X-GitHub-Login: curbengh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feature was introduced in v2.43.0
---
 nixos/modules/services/networking/i2pd.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
index 3f6cb97296b5..cc211a76c021 100644
--- a/nixos/modules/services/networking/i2pd.nix
+++ b/nixos/modules/services/networking/i2pd.nix
@@ -155,6 +155,11 @@ let
       (boolOpt "enabled" cfg.ntcp2.enable)
       (boolOpt "published" cfg.ntcp2.published)
       (intOpt "port" cfg.ntcp2.port)
+      (sec "ssu2")
+      (boolOpt "enabled" cfg.ssu2.enable)
+      (boolOpt "published" cfg.ssu2.published)
+    ] ++ (optionalNullInt "port" cfg.ssu2.port)
+      ++ [
       (sec "addressbook")
       (strOpt "defaulturl" cfg.addressbook.defaulturl)
     ] ++ (optionalEmptyList "subscriptions" cfg.addressbook.subscriptions)
@@ -345,6 +350,17 @@ in
       ntcp = mkEnableTrueOption "ntcp";
       ssu = mkEnableTrueOption "ssu";
 
+      ssu2.enable = mkEnableTrueOption "SSU2";
+      ssu2.published = mkEnableTrueOption (lib.mdDoc "SSU2 publication");
+      ssu2.port = mkOption {
+        type = with types; nullOr port;
+        default = null;
+        description = lib.mdDoc ''
+          Port to listen for incoming SSU2 connections.
+          Router defaults to the I2P listen port or port + 1 if {command}`ssu` is enabled.
+        '';
+      };
+
       notransit = mkEnableOption (lib.mdDoc "notransit") // {
         description = lib.mdDoc ''
           Tells the router to not accept transit tunnels during startup.
