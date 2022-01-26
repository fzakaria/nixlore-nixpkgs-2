From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/thelounge: make formatting more consistent
Date: Wed, 26 Jan 2022 01:49:48 +0000
Message-ID: <156796.patch.54572a7ee90b@nixpkgs.nixlore.dev>
In-Reply-To: <156796@nixpkgs.nixlore.dev>
References: <156796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156796/commits/54572a7ee90ba8cffe6246ff5766f43637556480
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/thelounge.nix | 24 ++++++++++---------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
index 782cad1f641a..6c82456fd4bb 100644
--- a/nixos/modules/services/networking/thelounge.nix
+++ b/nixos/modules/services/networking/thelounge.nix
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
@@ -73,14 +73,16 @@ in
     extraConfig = mkOption {
       default = { };
       type = types.attrs;
-      example = literalExpression ''{
-        reverseProxy = true;
-        defaults = {
-          name = "Your Network";
-          host = "localhost";
-          port = 6697;
-        };
-      }'';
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
@@ -168,7 +170,7 @@ in
       environment.THELOUNGE_PACKAGES = mkIf (cfg.plugins != [ ]) "${plugins}";
       serviceConfig = {
         User = "thelounge";
-        StateDirectory = baseNameOf dataDir;
+        StateDirectory = builtins.baseNameOf dataDir;
         ExecStart = "${pkgs.thelounge}/bin/thelounge start";
       };
     };
