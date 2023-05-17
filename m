From: "Markus Cisler" <markus.cisler@hashicorp.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/thelounge: add package option
Date: Wed, 17 May 2023 03:35:39 +0000
Message-ID: <232339.patch.a0b7802372dc@nixpkgs.nixlore.dev>
In-Reply-To: <232339@nixpkgs.nixlore.dev>
References: <232339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232339/commits/a0b7802372dc59317d06c474ea4de00e7f04c09f
X-GitHub-Login: bl1nk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a package option to the thelounge NixOS module.
---
 nixos/modules/services/networking/thelounge.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
index a188ffe866b5..2c4c32bc7cf3 100644
--- a/nixos/modules/services/networking/thelounge.nix
+++ b/nixos/modules/services/networking/thelounge.nix
@@ -25,6 +25,8 @@ in
   options.services.thelounge = {
     enable = mkEnableOption (lib.mdDoc "The Lounge web IRC client");
 
+    package = mkPackageOptionMD pkgs "thelounge" { };
+
     public = mkOption {
       type = types.bool;
       default = false;
@@ -93,11 +95,11 @@ in
       serviceConfig = {
         User = "thelounge";
         StateDirectory = baseNameOf dataDir;
-        ExecStart = "${pkgs.thelounge}/bin/thelounge start";
+        ExecStart = "${getExe cfg.package} start";
       };
     };
 
-    environment.systemPackages = [ pkgs.thelounge ];
+    environment.systemPackages = [ cfg.package ];
   };
 
   meta = {
