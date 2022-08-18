From: "Paul Haerle" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/rmfakecloud: expose serviceDataDir option
Date: Thu, 18 Aug 2022 20:24:14 +0000
Message-ID: <187339.patch.a0e59fbfbe03@nixpkgs.nixlore.dev>
In-Reply-To: <187339@nixpkgs.nixlore.dev>
References: <187339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187339/commits/a0e59fbfbe03c91840868bf38c4d9a6a91851905
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the path rmfakecloud stores it data at user-configurable. Before, one could set DATADIR via cfg.extraSettings, but then the rmfakecloud process could not access its storage, as the systemd service is restricted to serviceDataDir, which wasn't user-configurable before.
---
 nixos/modules/services/misc/rmfakecloud.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/misc/rmfakecloud.nix b/nixos/modules/services/misc/rmfakecloud.nix
index 2feb663f7cb6..9dba18f67de1 100644
--- a/nixos/modules/services/misc/rmfakecloud.nix
+++ b/nixos/modules/services/misc/rmfakecloud.nix
@@ -4,8 +4,6 @@ with lib;
 
 let
   cfg = config.services.rmfakecloud;
-  serviceDataDir = "/var/lib/rmfakecloud";
-
 in {
   options = {
     services.rmfakecloud = {
@@ -22,6 +20,17 @@ in {
         '';
       };
 
+      stateDir = mkOption {
+        type = types.path;
+        default = "/var/lib/rmfakecloud";
+        description = lib.mdDoc ''
+          The rmfakecloud directory used to store all data. If left as the default value
+          this directory will automatically be created before the rmfakecloud server starts, otherwise
+          you are responsible for ensuring the directory exists with appropriate ownership
+          and permissions.
+        '';
+      };
+
       storageUrl = mkOption {
         type = types.str;
         example = "https://local.appspot.com";
@@ -49,7 +58,7 @@ in {
       extraSettings = mkOption {
         type = with types; attrsOf str;
         default = { };
-        example = { DATADIR = "/custom/path/for/rmfakecloud/data"; };
+        example = { RM_HTTPS_COOKIE = "1"; };
         description = ''
           Extra settings in the form of a set of key-value pairs.
           For tokens and secrets, use `environmentFile` instead.
@@ -82,6 +91,7 @@ in {
         STORAGE_URL = cfg.storageUrl;
         PORT = toString cfg.port;
         LOGLEVEL = cfg.logLevel;
+        DATADIR = cfg.stateDir;
       } // cfg.extraSettings;
 
       preStart = ''
@@ -136,8 +146,8 @@ in {
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
         SystemCallArchitectures = "native";
-        WorkingDirectory = serviceDataDir;
-        StateDirectory = baseNameOf serviceDataDir;
+        WorkingDirectory = cfg.stateDir;
+        StateDirectory = mkIf (cfg.stateDir == "/var/lib/rmfakecloud") "rmfakecloud";
         UMask = 0027;
       };
     };
