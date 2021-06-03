From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/knot: support RFC42-style config
Date: Thu, 03 Jun 2021 18:07:00 +0000
Message-ID: <125543.patch.beb5fbfa2101@nixpkgs.nixlore.dev>
In-Reply-To: <125543@nixpkgs.nixlore.dev>
References: <125543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125543/commits/beb5fbfa21012b1c40e5af9c97aaae4ea90958f3
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/knot.nix | 46 ++++++++++++++++------
 1 file changed, 35 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
index 12ff89fe8492..32312730482a 100644
--- a/nixos/modules/services/networking/knot.nix
+++ b/nixos/modules/services/networking/knot.nix
@@ -5,14 +5,19 @@ with lib;
 let
   cfg = config.services.knot;
 
-  configFile = pkgs.writeTextFile {
-    name = "knot.conf";
-    text = (concatMapStringsSep "\n" (file: "include: ${file}") cfg.keyFiles) + "\n" +
-           cfg.extraConfig;
-    checkPhase = lib.optionalString (cfg.keyFiles == []) ''
-      ${cfg.package}/bin/knotc --config=$out conf-check
-    '';
-  };
+  configFormat = pkgs.formats.knotConf {knot = cfg.package;};
+
+  configFile =
+    if cfg.extraConfig != null then
+      pkgs.writeTextFile {
+        name = "knot.conf";
+        text = (concatMapStringsSep "\n" (file: "include: ${file}") cfg.keyFiles) + "\n" +
+               cfg.extraConfig;
+        checkPhase = lib.optionalString (cfg.keyFiles == []) ''
+          ${cfg.package}/bin/knotc --config=$out conf-check
+        '';
+      }
+    else configFormat.generate "knot.conf" cfg.settings;
 
   socketFile = "/run/knot/knot.sock";
 
@@ -43,7 +48,7 @@ in {
         type = types.listOf types.str;
         default = [];
         description = ''
-          List of additional command line paramters for knotd
+          List of additional command line parameters for knotd
         '';
       };
 
@@ -61,13 +66,22 @@ in {
       };
 
       extraConfig = mkOption {
-        type = types.lines;
-        default = "";
+        type = types.nullOr types.lines;
+        default = null;
         description = ''
           Extra lines to be added verbatim to knot.conf
         '';
       };
 
+      settings = mkOption {
+        type = types.nullOr configFormat.type;
+        default = null;
+        description = ''
+          Nix structured representation of knot.conf. Mutually
+          exclusive with the use of extraConfig.
+        '';
+      };
+
       package = mkOption {
         type = types.package;
         default = pkgs.knot-dns;
@@ -80,6 +94,16 @@ in {
   };
 
   config = mkIf config.services.knot.enable {
+    assertions = lib.singleton {
+      assertion = cfg.extraConfig == null || cfg.settings == null;
+      message = "Only one of services.knot.extraConfig and services.knot.settings may be defined.";
+    };
+    services.knot = {
+      settings = lib.mkIf (cfg.extraConfig == null) {
+        include = cfg.keyFiles;
+      };
+    };
+
     users.users.knot = {
       isSystemUser = true;
       group = "knot";
