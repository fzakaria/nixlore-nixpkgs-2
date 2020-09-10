From: "Finn Behrens" <me@kloenk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd.tmpfiles: add structured attrs
Date: Thu, 10 Sep 2020 20:00:26 +0000
Message-ID: <97702.patch.2a6679418677@nixpkgs.nixlore.dev>
In-Reply-To: <97702@nixpkgs.nixlore.dev>
References: <97702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97702/commits/2a6679418677519be5029955bb71cef7af9c7c81
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 80 ++++++++++++++++++++++++++-
 1 file changed, 77 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 74d6957678f5..654dd7397d09 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -746,6 +746,70 @@ in
       '';
     };
 
+    systemd.tmpfiles.paths = mkOption {
+      description = ''
+        Attributes to automaticly create and remove files. See
+        <citerefentry><refentrytitle>tmpfiles.d</refentrytitle><manvolnum>5</manvolnum></citerefentry>
+        for the exact format.
+      '';
+      default = {};
+      example = {
+        d."/tmp" = {
+          mode = "1777";
+          user = "root";
+          group = "root";
+          age = "10d";
+        };
+      };
+      type = types.attrsOf (types.attrsOf (types.submodule (
+        { name, ... }:
+        {
+          options = let
+            emptyOption = description: mkOption {
+              type = types.str;
+              default = "-";
+              inherit description;
+            };
+          in {
+            path = mkOption {
+              type = types.str;
+              default = name;
+              description = "The path to the file to create";
+            };
+            enable = mkOption {
+              type = types.bool;
+              default = true;
+              description = "disable this tmpfile rule";
+            };
+            mode = emptyOption ''
+              File acces mode. See
+              <link xlink:href="https://www.freedesktop.org/software/systemd/man/tmpfiles.d.html#Mode">
+              tmpfiles.d(5)</link>
+            '';
+            user = emptyOption ''
+              User of the tmpfile. See
+              <link xlink:href="https://www.freedesktop.org/software/systemd/man/tmpfiles.d.html#User,%20Group">
+              tmpfiles.d(5)</link>
+            '';
+            group = emptyOption ''
+              Group of the tmpfile. See
+              <link xlink:href="https://www.freedesktop.org/software/systemd/man/tmpfiles.d.html#User,%20Group">
+              tmpfiles.d(5)</link>
+            '';
+            age = emptyOption ''
+              Age to delete the file. See
+              <link xlink:href="https://www.freedesktop.org/software/systemd/man/tmpfiles.d.html#Age">
+              tmpfiles.d(5)</link>
+            '';
+            argument = emptyOption ''
+              Argument for the type. See
+              <link xlink:href="https://www.freedesktop.org/software/systemd/man/tmpfiles.d.html#Argument">
+              tmpfiles.d(5)</link>
+            '';
+          };
+        })));
+    };
+
     systemd.tmpfiles.packages = mkOption {
       type = types.listOf types.package;
       default = [];
@@ -891,7 +955,9 @@ in
       in optional
       (type == "oneshot" && (restart == "always" || restart == "on-success"))
       "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'")
-      cfg.services);
+      cfg.services) ++ optional (cfg.tmpfiles.rules != [ ]) ''
+        systemd.tmpfiles.`rules` is deprecated, please use systemd.tmpfiles.`paths`.
+      '';
 
     system.build.units = cfg.units;
 
@@ -1040,7 +1106,14 @@ in
         unitConfig.X-StopOnReconfiguration = true;
       };
 
-    systemd.tmpfiles.packages = [
+    systemd.tmpfiles.packages = let
+      /*writeRule = path: if path.enable then
+        "${path.type} ${path.path} ${path.mode} ${path.user} ${path.group} ${path.age} ${path.arguments}"
+        else "";*/
+        writeRules = type: paths: concatStringsSep "\n" (mapAttrsToList (name: path: writeRule type path) paths);
+        writeRule = type: path: if path.enable then
+          "${type} ${path.path} ${path.mode} ${path.user} ${path.group} ${path.age} ${path.argument}" else "";
+      in [
       # Default tmpfiles rules provided by systemd
       (pkgs.runCommand "systemd-default-tmpfiles" {} ''
         mkdir -p $out/lib/tmpfiles.d
@@ -1063,9 +1136,10 @@ in
         destination = "/lib/tmpfiles.d/00-nixos.conf";
         text = ''
           # This file is created automatically and should not be modified.
-          # Please change the option ‘systemd.tmpfiles.rules’ instead.
+          # Please change the option ‘systemd.tmpfiles.paths’ instead.
 
           ${concatStringsSep "\n" cfg.tmpfiles.rules}
+          ${concatStringsSep "\n" (mapAttrsToList (type: paths: writeRules type paths) cfg.tmpfiles.paths)}
         '';
       })
     ];
