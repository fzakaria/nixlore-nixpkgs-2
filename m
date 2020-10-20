From: "V" <v@anomalous.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] nixos/defaults: subsume users.defaultUserShell
Date: Tue, 20 Oct 2020 08:07:41 +0000
Message-ID: <101127.patch.66071448860f@nixpkgs.nixlore.dev>
In-Reply-To: <101127@nixpkgs.nixlore.dev>
References: <101127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101127/commits/66071448860f56e9461d4ce10e8dbe3e38ad293a
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since users.defaults is intended to hold options for selecting
default programs, it makes sense to deprecate users.defaultUserShell
and incorporate its functionality here.
---
 nixos/doc/manual/release-notes/rl-2103.xml |  6 +++
 nixos/modules/config/defaults.nix          | 19 +++++++++-
 nixos/modules/config/users-groups.nix      |  6 +--
 nixos/modules/programs/bash/bash.nix       | 18 ---------
 nixos/modules/programs/shadow.nix          | 44 +++++++++-------------
 nixos/modules/programs/zsh/zsh.nix         |  4 +-
 6 files changed, 45 insertions(+), 52 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
index e278b1720474..64f98c831179 100644
--- a/nixos/doc/manual/release-notes/rl-2103.xml
+++ b/nixos/doc/manual/release-notes/rl-2103.xml
@@ -188,6 +188,12 @@ users.defaults = {
       please note that your non-root pools will now be forcibly imported.
     </para>
    </listitem>
+   <listitem>
+    <para>
+     <option>users.defaultUserShell</option> has been renamed to
+     <link linkend="opt-users.defaults.shell">users.defaults.shell</link>.
+    </para>
+   </listitem>
   </itemizedlist>
  </section>
 
diff --git a/nixos/modules/config/defaults.nix b/nixos/modules/config/defaults.nix
index 39cc90787c67..910c2347e4aa 100644
--- a/nixos/modules/config/defaults.nix
+++ b/nixos/modules/config/defaults.nix
@@ -38,10 +38,27 @@ in {
         </programlisting>
       '';
     };
+
+    shell = mkOption {
+      type = types.shellPackage;
+      default = pkgs.bashInteractive;
+      defaultText = literalExample "pkgs.bashInteractive";
+      example = literalExample "pkgs.zsh";
+      description = ''
+        The package to use as the default shell.
+
+        To select an alternate shell from the package, set its
+        shellPath passthru to the executable path. For example:
+
+        <programlisting>
+        users.defaults.shell = pkgs.bashInteractive // { shellPath = "/bin/sh"; };
+        </programlisting>
+      '';
+    };
   };
 
   config = {
-    environment.systemPackages = [ cfg.editor cfg.pager ];
+    environment.systemPackages = [ cfg.editor cfg.pager cfg.shell ];
 
     environment.variables = {
       EDITOR = mkDefault cfg.editor.editorCommand;
diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 72285fe631da..2e0f53932c0c 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -210,7 +210,7 @@ let
         default = false;
         description = ''
           If true, the user's shell will be set to
-          <option>users.defaultUserShell</option>.
+          <option>users.defaults.shell</option>.
         '';
       };
 
@@ -295,7 +295,7 @@ let
 
     config = mkMerge
       [ { name = mkDefault name;
-          shell = mkIf config.useDefaultShell (mkDefault cfg.defaultUserShell);
+          shell = mkIf config.useDefaultShell (mkDefault cfg.defaults.shell);
         }
         (mkIf config.isNormalUser {
           group = mkDefault "users";
@@ -518,7 +518,7 @@ in {
         uid = ids.uids.root;
         description = "System administrator";
         home = "/root";
-        shell = mkDefault cfg.defaultUserShell;
+        shell = mkDefault cfg.defaults.shell;
         group = "root";
       };
       nobody = {
diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
index 1b3254b54a59..3165e35953b3 100644
--- a/nixos/modules/programs/bash/bash.nix
+++ b/nixos/modules/programs/bash/bash.nix
@@ -51,22 +51,6 @@ in
   options = {
 
     programs.bash = {
-
-      /*
-      enable = mkOption {
-        default = true;
-        description = ''
-          Whenever to configure Bash as an interactive shell.
-          Note that this tries to make Bash the default
-          <option>users.defaultUserShell</option>,
-          which in turn means that you might need to explicitly
-          set this variable if you have another shell configured
-          with NixOS.
-        '';
-        type = types.bool;
-      };
-      */
-
       shellAliases = mkOption {
         default = {};
         description = ''
@@ -231,8 +215,6 @@ in
     # priority to allow user override using both .text and .source.
     environment.etc.inputrc.source = mkOptionDefault ./inputrc;
 
-    users.defaultUserShell = mkDefault pkgs.bashInteractive;
-
     environment.pathsToLink = optionals cfg.enableCompletion [
       "/etc/bash_completion.d"
       "/share/bash-completion"
diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
index 386ded9d98b6..4a6b387183e5 100644
--- a/nixos/modules/programs/shadow.nix
+++ b/nixos/modules/programs/shadow.nix
@@ -46,34 +46,24 @@ let
 in
 
 {
-
-  ###### interface
-
-  options = {
-
-    users.defaultUserShell = lib.mkOption {
-      description = ''
-        This option defines the default shell assigned to user
-        accounts. This can be either a full system path or a shell package.
-
-        This must not be a store path, since the path is
-        used outside the store (in particular in /etc/passwd).
-      '';
-      example = literalExample "pkgs.zsh";
-      type = types.either types.path types.shellPackage;
-    };
-
-  };
-
-
-  ###### implementation
+  imports = [
+    (mkChangedOptionModule [ "users" "defaultUserShell" ] [ "users" "defaults" "shell" ]
+      (config:
+        let
+          value = config.users.defaultUserShell;
+          basename = builtins.baseNameOf value;
+          pkg = pkgs.${basename};
+          basenameIsPkgName =
+            hasAttr basename pkgs &&
+            types.shellPackage.check pkg &&
+            utils.toShellPath pkg == value;
+        in if types.shellPackage.check value then value
+          else if basenameIsPkgName then pkg
+          else throw "could not figure out which package provides ${value}"))
+  ];
 
   config = {
-
-    environment.systemPackages =
-      lib.optional config.users.mutableUsers pkgs.shadow ++
-      lib.optional (types.shellPackage.check config.users.defaultUserShell)
-        config.users.defaultUserShell;
+    environment.systemPackages = optional config.users.mutableUsers pkgs.shadow;
 
     environment.etc =
       { # /etc/login.defs: global configuration for pwdutils.  You
@@ -85,7 +75,7 @@ in
           ''
             GROUP=100
             HOME=/home
-            SHELL=${utils.toShellPath config.users.defaultUserShell}
+            SHELL=${utils.toShellPath config.users.defaults.shell}
           '';
       };
 
diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
index 049a315c7622..1f54faa9f4ea 100644
--- a/nixos/modules/programs/zsh/zsh.nix
+++ b/nixos/modules/programs/zsh/zsh.nix
@@ -47,7 +47,7 @@ in
           Whether to configure zsh as an interactive shell. To enable zsh for
           a particular user, use the <option>users.users.&lt;name?&gt;.shell</option>
           option for that user. To enable zsh system-wide use the
-          <option>users.defaultUserShell</option> option.
+          <option>users.defaults.shell</option> option.
         '';
         type = types.bool;
       };
@@ -283,8 +283,6 @@ in
 
     environment.pathsToLink = optional cfg.enableCompletion "/share/zsh";
 
-    #users.defaultUserShell = mkDefault "/run/current-system/sw/bin/zsh";
-
     environment.shells =
       [ "/run/current-system/sw/bin/zsh"
         "${pkgs.zsh}/bin/zsh"
