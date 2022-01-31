From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/thelounge: make formatting more consistent
Date: Mon, 31 Jan 2022 04:20:17 +0000
Message-ID: <157477.patch.999354f90d7b@nixpkgs.nixlore.dev>
In-Reply-To: <157477@nixpkgs.nixlore.dev>
References: <157477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157477/commits/999354f90d7be1425ea22970b1d807bd2382940b
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/thelounge/default.nix | 28 ++++++++++---------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/networking/thelounge/default.nix b/nixos/modules/services/networking/thelounge/default.nix
index 596110b44b09..6d1d3fa05b14 100644
--- a/nixos/modules/services/networking/thelounge/default.nix
+++ b/nixos/modules/services/networking/thelounge/default.nix
@@ -13,9 +13,9 @@ let
   };
   plugins = pkgs.runCommandLocal "thelounge-plugins" { } ''
     mkdir -p $out/node_modules
-    echo ${escapeShellArg (builtins.toJSON pluginManifest)} >> $out/package.json
+    echo ${escapeShellArg (builtins.toJSON pluginManifest)} > $out/package.json
     ${concatMapStringsSep "\n" (pkg: ''
-    ln -s ${pkg}/lib/node_modules/${getName pkg} $out/node_modules/${getName pkg}
+      ln -s ${pkg}/lib/node_modules/${getName pkg} $out/node_modules/${getName pkg}
     '') cfg.plugins}
   '';
   userOptions = {
@@ -71,16 +71,18 @@ in
     };
 
     extraConfig = mkOption {
-      default = { };
       type = types.attrs;
-      example = literalExpression ''{
-        reverseProxy = true;
-        defaults = {
-          name = "Your Network";
-          host = "localhost";
-          port = 6697;
-        };
-      }'';
+      default = { };
+      example = literalExpression ''
+        {
+          reverseProxy = true;
+          defaults = {
+            name = "Your Network";
+            host = "localhost";
+            port = 6697;
+          };
+        }
+      '';
       description = ''
         The Lounge's <filename>config.js</filename> contents as attribute set (will be
         converted to JSON to generate the configuration file).
@@ -93,8 +95,8 @@ in
     };
 
     plugins = mkOption {
-      default = [ ];
       type = types.listOf types.package;
+      default = [ ];
       example = literalExpression "[ pkgs.theLoungePlugins.themes.solarized ]";
       description = ''
         The Lounge plugins to install. Plugins can be found in
@@ -177,7 +179,7 @@ in
       environment.THELOUNGE_PACKAGES = mkIf (cfg.plugins != [ ]) "${plugins}";
       serviceConfig = {
         User = "thelounge";
-        StateDirectory = baseNameOf dataDir;
+        StateDirectory = builtins.baseNameOf dataDir;
         ExecStart = "${pkgs.thelounge}/bin/thelounge start";
       };
     };
