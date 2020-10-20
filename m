From: "V" <v@anomalous.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] nixos/vim: remove
Date: Tue, 20 Oct 2020 08:07:42 +0000
Message-ID: <101127.patch.2c5da347472f@nixpkgs.nixlore.dev>
In-Reply-To: <101127@nixpkgs.nixlore.dev>
References: <101127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101127/commits/2c5da347472fecc1af2a1db76a8be125b860d586
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This module is made redundant by the users.defaults.editor option.
---
 nixos/doc/manual/release-notes/rl-2103.xml |  6 ++++
 nixos/modules/module-list.nix              |  1 -
 nixos/modules/programs/vim.nix             | 33 ----------------------
 nixos/modules/rename.nix                   |  2 ++
 4 files changed, 8 insertions(+), 34 deletions(-)
 delete mode 100644 nixos/modules/programs/vim.nix

diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
index 64f98c831179..086dfbd3259b 100644
--- a/nixos/doc/manual/release-notes/rl-2103.xml
+++ b/nixos/doc/manual/release-notes/rl-2103.xml
@@ -194,6 +194,12 @@ users.defaults = {
      <link linkend="opt-users.defaults.shell">users.defaults.shell</link>.
     </para>
    </listitem>
+   <listitem>
+    <para>
+     The <varname>programs.vim</varname> module has been removed.
+     Use <link linkend="opt-users.defaults.editor">users.defaults.editor</link> instead.
+    </para>
+   </listitem>
   </itemizedlist>
  </section>
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f419ce4dd873..66f2f5a7d6f4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -170,7 +170,6 @@
   ./programs/udevil.nix
   ./programs/usbtop.nix
   ./programs/venus.nix
-  ./programs/vim.nix
   ./programs/wavemon.nix
   ./programs/waybar.nix
   ./programs/wireshark.nix
diff --git a/nixos/modules/programs/vim.nix b/nixos/modules/programs/vim.nix
deleted file mode 100644
index 9f46dff2a293..000000000000
--- a/nixos/modules/programs/vim.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.programs.vim;
-in {
-  options.programs.vim = {
-    defaultEditor = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        When enabled, installs vim and configures vim to be the default editor
-        using the EDITOR environment variable.
-      '';
-    };
-
-    package = mkOption {
-      type = types.package;
-      default = pkgs.vim;
-      defaultText = "pkgs.vim";
-      example = "pkgs.vimHugeX";
-      description = ''
-        vim package to use.
-      '';
-    };
-  };
-
-  config = mkIf cfg.defaultEditor {
-    environment.systemPackages = [ cfg.package ];
-    environment.variables = { EDITOR = mkOverride 900 "vim"; };
-  };
-}
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index a87db475e012..e350b3801a72 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -70,6 +70,8 @@ with lib;
 
     (mkRemovedOptionModule [ "services" "seeks" ] "")
 
+    (mkRemovedOptionModule [ "programs" "vim" ] "Use users.defaults.editor instead")
+
     # Do NOT add any option renames here, see top of the file
   ];
 }
