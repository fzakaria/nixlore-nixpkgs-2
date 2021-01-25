From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/28] nixos/shellPkgs: fixing filtering of unneeded ouputs in per sh shellPkgs
Date: Mon, 25 Jan 2021 12:11:04 +0000
Message-ID: <110762.patch.227fe6f5181e@nixpkgs.nixlore.dev>
In-Reply-To: <110762@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762/commits/227fe6f5181e6ef3c700ad1f957060188ff057d8
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/shells-pkgs.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/config/shells-pkgs.nix b/nixos/modules/config/shells-pkgs.nix
index d1ab0a6ab55d..d41ff046e36e 100644
--- a/nixos/modules/config/shells-pkgs.nix
+++ b/nixos/modules/config/shells-pkgs.nix
@@ -10,15 +10,15 @@ let
 
   sh_phaseModule = sh: phase:
     let
-      phase_sh = phase + "_" + sh;
-      getPlugin = attrset.attrByPath [ phase_sh ] null;
+      outputName = phase + "_" + sh;
+      getPlugin = attrset.attrByPath [ outputName ] null;
       plugins = builtins.filter (p: null != (getPlugin p)) cfg;
     in
       {
         options = {
           environment.shellPkgs = mkOption {
             type = lsMod {
-              options = nameValuePair phase_sh (
+              options = nameValuePair outputName (
                 mkOption {
                   type = with types; nullOr path;
                   default = null;
@@ -31,7 +31,7 @@ let
           };
           programs."${sh}".shellPkgs = mkOption {
             type = lsMod {
-              options = nameValuePair phase_sh (
+              options = nameValuePair outputName (
                 mkOption {
                   type = with types; nullOr path;
                   default = null;
@@ -46,16 +46,16 @@ let
 
         config.programs."${sh}" = mkMerge [
           {
-            shellPkgs = filter (p: p?"${phase_sh}") config.environment.shellPkgs;
+            shellPkgs = filter (p: null != p."${outputName}") config.environment.shellPkgs;
           }
         ] ++ (
           map
-            (p: nameValuePair phase "source ${p."${phase_sh}"}")
+            (p: nameValuePair phase "source ${p."${outputName}"}")
             config.programs."${sh}".shellPkgs
         );
       };
   shModule = sh: let
-    phases_sh = map (phase: phase + "_" + sh) phases;
+    outputNames = map (phase: phase + "_" + sh) phases;
   in
     {
       imports = map (sh_phaseModule sh) phases;
@@ -70,12 +70,12 @@ let
       config.assertions = map (
         p: {
           assertion =
-            (lists.intersect phases_sh (attrFields config.programs."${sh}".shellPkgs)) != [];
+            (lists.intersect outputNames (filter (f: null != (p."${f}"or null)) (attrFields p))) != [];
           message = ''
-            ${toString p} must have at least one of ${strings.concatStringSep " , " phases_sh} attribute
+            ${toString p} must have at least one of ${strings.concatStringSep " , " outputNames} outputs.
           '';
         }
-      );
+      ) config.programs."${sh}".shellPkgs;
     };
 
 in
