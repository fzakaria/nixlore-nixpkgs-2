From: "V" <v@anomalous.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] nixos/defaults: init
Date: Tue, 20 Oct 2020 08:07:40 +0000
Message-ID: <101127.patch.f6e48f893d55@nixpkgs.nixlore.dev>
In-Reply-To: <101127@nixpkgs.nixlore.dev>
References: <101127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101127/commits/f6e48f893d559be3c6ed8cb217b6caa9f507b5fd
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This introduces a new set of options for configuring the default editor
and pager. users.defaults.editor can be set to any derivation with the
'editorCommand' attribute, which is a string suitable for being used as
the $EDITOR variable. Similarly, the option users.defaults.pager can be
set to any derivation with the 'pagerCommand' attribute, and controls
the $PAGER variable.

Of note: programs invoking $EDITOR and $PAGER expect the respective
program to not exit until the user has finished editing/viewing the
file, which means that any program that daemonises by default (such as
Atom or Sublime Text) needs an additional flag to be passed. Such flags
are specific to the program in question, and are usually documented in
manual pages and --help output.

This also means that the system path no longer implicitly contains nano
and less, which is probably welcome news for anyone with particularly
passionate opinions about text editors ;)
---
 lib/types.nix                              | 10 ++++-
 nixos/doc/manual/release-notes/rl-2103.xml | 16 +++++++
 nixos/modules/config/defaults.nix          | 51 ++++++++++++++++++++++
 nixos/modules/config/system-path.nix       |  2 -
 nixos/modules/module-list.nix              |  1 +
 nixos/modules/programs/environment.nix     |  2 -
 6 files changed, 76 insertions(+), 6 deletions(-)
 create mode 100644 nixos/modules/config/defaults.nix

diff --git a/lib/types.nix b/lib/types.nix
index ee891f8231b6..c49d18b9648e 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -336,10 +336,16 @@ rec {
         in if isDerivation res then res else toDerivation res;
     };
 
-    shellPackage = package // {
-      check = x: (package.check x) && (hasAttr "shellPath" x);
+    packageWithAttr = type: attr: package // {
+      name = "${type}Package";
+      description = "${type} package";
+      check = x: package.check x && hasAttr attr x;
     };
 
+    editorPackage = packageWithAttr "editor" "editorCommand";
+    pagerPackage = packageWithAttr "pager" "pagerCommand";
+    shellPackage = packageWithAttr "shell" "shellPath";
+
     path = mkOptionType {
       name = "path";
       check = x: isCoercibleToString x && builtins.substring 0 1 (toString x) == "/";
diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
index 5c017c65a253..e278b1720474 100644
--- a/nixos/doc/manual/release-notes/rl-2103.xml
+++ b/nixos/doc/manual/release-notes/rl-2103.xml
@@ -26,6 +26,22 @@
    <listitem>
     <para>GNOME desktop environment was upgraded to 3.38, see its <link xlink:href="https://help.gnome.org/misc/release-notes/3.38/">release notes</link>.</para>
    </listitem>
+   <listitem>
+    <para>
+     There is a new set of options for configuring the default editor and pager:
+     <link linkend="opt-users.defaults.editor">users.defaults.editor</link>, and
+     <link linkend="opt-users.defaults.pager">users.defaults.pager</link>, respectively.
+     The <varname>EDITOR</varname> and <varname>PAGER</varname> environment variables can be modified
+     by changing the <varname>editorCommand</varname> and <varname>pagerCommand</varname> passthru
+     attributes, respectively. For instance:
+<programlisting>
+users.defaults = {
+  editor = pkgs.vim // { editorCommand = "gvim -f"; };
+  pager = pkgs.most;
+};
+</programlisting>
+    </para>
+   </listitem>
   </itemizedlist>
  </section>
 
diff --git a/nixos/modules/config/defaults.nix b/nixos/modules/config/defaults.nix
new file mode 100644
index 000000000000..39cc90787c67
--- /dev/null
+++ b/nixos/modules/config/defaults.nix
@@ -0,0 +1,51 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  cfg = config.users.defaults;
+in {
+  options.users.defaults = {
+    editor = mkOption {
+      type = types.editorPackage;
+      default = pkgs.nano;
+      defaultText = literalExample "pkgs.nano";
+      example = literalExample "pkgs.kakoune";
+      description = ''
+        The package to use as the default editor.
+
+        To change the <varname>$EDITOR</varname> variable, set
+        the editorCommand passthru of the package. For example:
+
+        <programlisting>
+        users.defaults.editor = pkgs.vim // { editorCommand = "gvim -f"; };
+        </programlisting>
+      '';
+    };
+
+    pager = mkOption {
+      type = types.pagerPackage;
+      default = pkgs.less;
+      defaultText = literalExample "pkgs.less";
+      example = literalExample "pkgs.most";
+      description = ''
+        The package to use as the default pager.
+
+        To change the <varname>$PAGER</varname> variable, set
+        the pagerCommand passthru of the package. For example:
+
+        <programlisting>
+        users.defaults.pager = pkgs.less // { pagerCommand = "less -R"; };
+        </programlisting>
+      '';
+    };
+  };
+
+  config = {
+    environment.systemPackages = [ cfg.editor cfg.pager ];
+
+    environment.variables = {
+      EDITOR = mkDefault cfg.editor.editorCommand;
+      PAGER = mkDefault cfg.pager.pagerCommand;
+    };
+  };
+}
diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
index c65fa1a684f8..318074058fd5 100644
--- a/nixos/modules/config/system-path.nix
+++ b/nixos/modules/config/system-path.nix
@@ -27,9 +27,7 @@ let
       pkgs.gnutar
       pkgs.gzip
       pkgs.xz
-      pkgs.less
       pkgs.libcap
-      pkgs.nano
       pkgs.ncurses
       pkgs.netcat
       config.programs.ssh.package
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0a38fa317305..f419ce4dd873 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1,5 +1,6 @@
 [
   ./config/debug-info.nix
+  ./config/defaults.nix
   ./config/fonts/fontconfig.nix
   ./config/fonts/fontdir.nix
   ./config/fonts/fonts.nix
diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
index 8877356360a5..240cabe82aa5 100644
--- a/nixos/modules/programs/environment.nix
+++ b/nixos/modules/programs/environment.nix
@@ -18,8 +18,6 @@ in
 
     environment.variables =
       { NIXPKGS_CONFIG = "/etc/nix/nixpkgs-config.nix";
-        PAGER = mkDefault "less -R";
-        EDITOR = mkDefault "nano";
         XDG_CONFIG_DIRS = [ "/etc/xdg" ]; # needs to be before profile-relative paths to allow changes through environment.etc
       };
 
