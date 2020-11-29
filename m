From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/23] virtualisation/lxcfs: pam: use utils.pam.mkPamModule to register the module
Date: Sun, 29 Nov 2020 05:06:13 +0000
Message-ID: <105319.patch.a376ec562cf1@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319/commits/a376ec562cf15b077ff22370bb377178ada035e8
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 nixos/modules/virtualisation/lxcfs.nix | 41 +++++++++++---------------
 1 file changed, 17 insertions(+), 24 deletions(-)

diff --git a/nixos/modules/virtualisation/lxcfs.nix b/nixos/modules/virtualisation/lxcfs.nix
index b200e549f732..b3500ec67bbd 100644
--- a/nixos/modules/virtualisation/lxcfs.nix
+++ b/nixos/modules/virtualisation/lxcfs.nix
@@ -1,6 +1,6 @@
 # LXC Configuration
 
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, utils, ... }:
 
 with lib;
 
@@ -28,38 +28,31 @@ in {
 
     security.pam =
       let
-        pamModuleCfg = config.security.pam.modules.lxcfs;
-        moduleOptions = global: {
+        name = "lxcfs";
+        pamCfg = config.security.pam;
+        modCfg = pamCfg.modules.${name};
+      in utils.pam.mkPamModule {
+        inherit name;
+        mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable;
+
+        mkModuleOptions = global: {
           enable = mkOption {
             type = types.bool;
-            default = if global then cfg.enable else pamModuleCfg.enable;
+            default = if global then cfg.enable else modCfg.enable;
             description = ''
               Whether to authenticate against lxcfs using PAM
             '';
           };
         };
-      in
-      {
-        services = mkOption {
-          type = with types; attrsOf (submodule
-            ({ config, ... }: {
-              options = {
-                modules.lxcfs = moduleOptions false;
-              };
 
-              config = mkIf config.modules.lxcfs.enable {
-                session.lxcfs = {
-                  control = "optional";
-                  path = "${pkgs.lxc}/lib/security/pam_cgfs.so";
-                  args = [ "-c" "all" ];
-                  order = 19000;
-                };
-              };
-            })
-          );
+        mkSessionConfig = svcCfg: {
+          ${name} = {
+            control = "optional";
+            path = "${pkgs.lxc}/lib/security/pam_cgfs.so";
+            args = [ "-c" "all" ];
+            order = 19000;
+          };
         };
-
-        modules.lxcfs = moduleOptions true;
       };
   };
 
