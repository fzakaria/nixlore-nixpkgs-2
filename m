From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zathura: init
Date: Thu, 31 Mar 2022 20:13:29 +0000
Message-ID: <166709.patch.2ce253b06809@nixpkgs.nixlore.dev>
In-Reply-To: <166709@nixpkgs.nixlore.dev>
References: <166709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166709/commits/2ce253b06809e4d66f19d45b29182fab63a74e80
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds zathura as a module for nixos.
It allows for setting options and extra config on a system level.
---
 .../from_md/release-notes/rl-2205.section.xml |  7 ++
 .../manual/release-notes/rl-2205.section.md   |  2 +
 nixos/modules/programs/zathura.nix            | 70 +++++++++++++++++++
 3 files changed, 79 insertions(+)
 create mode 100644 nixos/modules/programs/zathura.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index 99af050d7baf..2cb35e856cd6 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -1786,6 +1786,13 @@
           generating host-global NNCP configuration.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          Added a module which allows configuration of zathura
+          <literal>programs.zathura</literal>, it follows the same
+          options as the home manager module.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
 </section>
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 3e883625664e..0059cf5c4438 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -618,4 +618,6 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - The `programs.nncp` options were added for generating host-global NNCP configuration.
 
+- Added a module which allows configuration of zathura `programs.zathura`, it follows the same options as the home manager module.
+
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/programs/zathura.nix b/nixos/modules/programs/zathura.nix
new file mode 100644
index 000000000000..e573e542aa23
--- /dev/null
+++ b/nixos/modules/programs/zathura.nix
@@ -0,0 +1,70 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.programs.zathura;
+
+  formatLine = n: v:
+    let
+      formatValue = v:
+        if isBool v then (if v then "true" else "false") else toString v;
+    in ''set ${n}	"${formatValue v}"'';
+
+in {
+
+  options.programs.zathura = {
+    enable = mkEnableOption ''
+      Zathura, a highly customizable and functional document viewer
+      focused on keyboard interaction'';
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.zathura;
+      defaultText = "pkgs.zathura";
+      description = "The Zathura package to use";
+    };
+
+    options = mkOption {
+      default = { };
+      type = with types; attrsOf (either str (either bool int));
+      description = ''
+        Add <option>:set</option> command options to zathura and make
+        them permanent. See
+        <citerefentry>
+          <refentrytitle>zathurarc</refentrytitle>
+          <manvolnum>5</manvolnum>
+        </citerefentry>
+        for the full list of options.
+      '';
+      example = {
+        default-bg = "#000000";
+        default-fg = "#FFFFFF";
+      };
+    };
+
+    extraConfig = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Additional commands for zathura that will be added to the
+        <filename>zathurarc</filename> file.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment = {
+      systemPackages = [ cfg.package ];
+
+      etc.zathurarc.source =
+        pkgs.writeText "zathurarc" (concatStringsSep "\n" ([ ]
+          ++ optional (cfg.extraConfig != "") cfg.extraConfig
+          ++ mapAttrsToList formatLine cfg.options) + "\n");
+    };
+
+  };
+
+  meta.maintainers = with maintainers; [ alexnortung ];
+}
