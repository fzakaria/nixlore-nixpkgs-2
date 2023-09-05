From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/shells-environment: also expose raw variable values
Date: Tue, 05 Sep 2023 14:02:05 +0000
Message-ID: <253431.patch.ac749718dd8c@nixpkgs.nixlore.dev>
In-Reply-To: <253431@nixpkgs.nixlore.dev>
References: <253431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253431/commits/ac749718dd8cc52fbec16081d750f85e5eaccf88
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For non-POSIX shells that won't source /etc/set-environment
---
 nixos/modules/config/shells-environment.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index bc6583442edf2..f7412a6ee68b6 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -9,7 +9,7 @@ let
 
   cfg = config.environment;
 
-  exportedEnvVars =
+  finalEnvironment =
     let
       absoluteVariables =
         mapAttrs (n: toList) cfg.variables;
@@ -22,10 +22,7 @@ let
       allVariables =
         zipAttrsWith (n: concatLists) [ absoluteVariables suffixedVariables ];
 
-      exportVariables =
-        mapAttrsToList (n: v: ''export ${n}="${concatStringsSep ":" v}"'') allVariables;
-    in
-      concatStringsSep "\n" exportVariables;
+  in mapAttrs (n: concatStringsSep ":") allVariables;
 in
 
 {
@@ -189,7 +186,13 @@ in
     # and discoverability (see motivation of #30418).
     environment.etc.set-environment.source = config.system.build.setEnvironment;
 
-    system.build.setEnvironment = pkgs.writeText "set-environment"
+    # Not all shells are POSIX, so also expose the raw data here.
+    system.build.environment = finalEnvironment;
+
+    system.build.setEnvironment = let
+      exportVariables = mapAttrsToList (n: v: ''export ${n}="${v}"'') finalEnvironment;
+      exportedEnvVars = concatStringsSep "\n" exportVariables;
+    in pkgs.writeText "set-environment"
       ''
         # DO NOT EDIT -- this file has been generated automatically.
 
