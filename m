From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/28] nixos/shellPkgs: added per shell shellPkgs
Date: Mon, 25 Jan 2021 12:10:59 +0000
Message-ID: <110762.patch.35caa273f54e@nixpkgs.nixlore.dev>
In-Reply-To: <110762@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762/commits/35caa273f54eae0290d76ba16ff011d96712ad83
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/shells-pkgs.nix | 91 +++++++++++++++++++++-------
 1 file changed, 70 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/config/shells-pkgs.nix b/nixos/modules/config/shells-pkgs.nix
index 37c50eeff12a..d1ab0a6ab55d 100644
--- a/nixos/modules/config/shells-pkgs.nix
+++ b/nixos/modules/config/shells-pkgs.nix
@@ -1,43 +1,92 @@
 { config, pkgs, lib, ... }:
 with lib;
 let
-  cfg = config.environment.shellPkgs;
   lsMod = m: with types; listOf submodule m;
-  nvp = attrsets.nameValuePair;
+  inherit (attrsets) nameValuePair mapAttrs;
+  attrFIelds = mapAttrs (n: v: n);
+  inherit (builtins) filter;
   phases = [ "shellInit" "promptInit" "loginShellInit" "interactiveShellInit" ];
   shells = [ "bash" "fish" "zsh" ];
 
-  shModule = sh: phase:
+  sh_phaseModule = sh: phase:
     let
       phase_sh = phase + "_" + sh;
       getPlugin = attrset.attrByPath [ phase_sh ] null;
       plugins = builtins.filter (p: null != (getPlugin p)) cfg;
-    in {
-      options.environment.shellPkgs = mkOption {
-        type = lsMod {
-          options = nvp phase_sh (mkOption {
-            type = with types; nullOr path;
-            default = null;
-            description = ''
-              Path to a script that will be added to ${sh}.${phase}.
-            '';
-          });
+    in
+      {
+        options = {
+          environment.shellPkgs = mkOption {
+            type = lsMod {
+              options = nameValuePair phase_sh (
+                mkOption {
+                  type = with types; nullOr path;
+                  default = null;
+                  description = ''
+                    Path to a script that will be added to ${sh}.${phase}.
+                  '';
+                }
+              );
+            };
+          };
+          programs."${sh}".shellPkgs = mkOption {
+            type = lsMod {
+              options = nameValuePair phase_sh (
+                mkOption {
+                  type = with types; nullOr path;
+                  default = null;
+                  description = ''
+                    Path to a script that will be added to ${sh}.${phase}.
+                  '';
+                }
+              );
+            };
+          };
         };
-      };
 
-      config.programs = nvp sh (nvp phase (mkMerge (map (p: "source '${getPlugin p}'\n") plugins)));
+        config.programs."${sh}" = mkMerge [
+          {
+            shellPkgs = filter (p: p?"${phase_sh}") config.environment.shellPkgs;
+          }
+        ] ++ (
+          map
+            (p: nameValuePair phase "source ${p."${phase_sh}"}")
+            config.programs."${sh}".shellPkgs
+        );
+      };
+  shModule = sh: let
+    phases_sh = map (phase: phase + "_" + sh) phases;
+  in
+    {
+      imports = map (sh_phaseModule sh) phases;
+      options.programs."${sh}".shellPkgs = mkOption {
+        default = [];
+        description = ''
+          A list of packages that will be added to the various phases of ${sh}.
+        '';
+        type =
+          lsMod { freeformType = with types; oneOf [ package (submodule {}) ]; };
+      };
+      config.assertions = map (
+        p: {
+          assertion =
+            (lists.intersect phases_sh (attrFields config.programs."${sh}".shellPkgs)) != [];
+          message = ''
+            ${toString p} must have at least one of ${strings.concatStringSep " , " phases_sh} attribute
+          '';
+        }
+      );
     };
 
-in {
-  imports = lists.concatMap
-    (f: map f phases)
-    (map shModule shells);
+in
+{
+  imports = map shModule shells;
   options.environment.shellPkgs = mkOption {
-    default = [ ];
+    default = [];
     description = ''
       A list of packages that will be added to the various phases of various shells.
     '';
     type =
-      lsMod { freeformType = with types; oneOf [ package (submodule { }) ]; };
+      lsMod { freeformType = with types; oneOf [ package (submodule {}) ]; };
   };
 }
