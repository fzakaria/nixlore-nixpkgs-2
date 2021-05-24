From: "Rose" <rosegayming@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thelounge: update publicity config
Date: Mon, 24 May 2021 14:26:47 +0000
Message-ID: <124262.patch.cbd38d2f98cb@nixpkgs.nixlore.dev>
In-Reply-To: <124262@nixpkgs.nixlore.dev>
References: <124262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124262/commits/cbd38d2f98cbce247e995ab1cb4138c2e509c26f
X-GitHub-Login: rosegayming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Lounge now uses the public key to set instance publicity.
---
 .../modules/services/networking/thelounge.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
index a1b06703484b..8ba1cfbe806f 100644
--- a/nixos/modules/services/networking/thelounge.nix
+++ b/nixos/modules/services/networking/thelounge.nix
@@ -1,25 +1,24 @@
 { pkgs, lib, config, ... }:
 
 with lib;
-
 let
   cfg = config.services.thelounge;
   dataDir = "/var/lib/thelounge";
   configJsData = "module.exports = " + builtins.toJSON (
-    { private = cfg.private; port = cfg.port; } // cfg.extraConfig
+    { public = cfg.public; port = cfg.port; } // cfg.extraConfig
   );
-in {
+in
+{
   options.services.thelounge = {
     enable = mkEnableOption "The Lounge web IRC client";
 
-    private = mkOption {
+    public = mkOption {
       type = types.bool;
       default = false;
       description = ''
-        Make your The Lounge instance private. You will need to configure user
-        accounts by using the (<command>thelounge</command>) command or by adding
-        entries in <filename>${dataDir}/users</filename>. You might need to restart
-        The Lounge after making changes to the state directory.
+        Make your The Lounge instance public.
+        Anyone can connect to IRC networks in this mode.
+        All IRC connections and channel scrollbacks are lost when a user leaves the client.
       '';
     };
 
@@ -30,7 +29,7 @@ in {
     };
 
     extraConfig = mkOption {
-      default = {};
+      default = { };
       type = types.attrs;
       example = literalExample ''{
         reverseProxy = true;
@@ -58,7 +57,7 @@ in {
       group = "thelounge";
       isSystemUser = true;
     };
-    users.groups.thelounge = {};
+    users.groups.thelounge = { };
     systemd.services.thelounge = {
       description = "The Lounge web IRC client";
       wantedBy = [ "multi-user.target" ];
