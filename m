From: "Danil Suetin" <suetin085@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/doas: add package option
Date: Wed, 26 Apr 2023 20:29:58 +0000
Message-ID: <228387.patch.0f203e73c02f@nixpkgs.nixlore.dev>
In-Reply-To: <228387@nixpkgs.nixlore.dev>
References: <228387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228387/commits/0f203e73c02f373cc014ac1f8814cfc2f978be36
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/doas.nix | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
index 115ca33efb5c..3d6dd00efb96 100644
--- a/nixos/modules/security/doas.nix
+++ b/nixos/modules/security/doas.nix
@@ -4,8 +4,6 @@ with lib;
 let
   cfg = config.security.doas;
 
-  inherit (pkgs) doas;
-
   mkUsrString = user: toString user;
 
   mkGrpString = group: ":${toString group}";
@@ -50,14 +48,9 @@ in
 
   options.security.doas = {
 
-    enable = mkOption {
-      type = with types; bool;
-      default = false;
-      description = lib.mdDoc ''
-        Whether to enable the {command}`doas` command, which allows
-        non-root users to execute commands as root.
-      '';
-    };
+    enable = mkEnableOption (mdDoc "{command}`doas` command, which allows non-root users to excute commands as root");
+
+    package = mkPackageOptionMD pkgs "doas" {};
 
     wheelNeedsPassword = mkOption {
       type = with types; bool;
@@ -249,11 +242,11 @@ in
       { setuid = true;
         owner = "root";
         group = "root";
-        source = "${doas}/bin/doas";
+        source = "${cfg.package}/bin/doas";
       };
 
     environment.systemPackages = [
-      doas
+      cfg.package
     ];
 
     security.pam.services.doas = {
