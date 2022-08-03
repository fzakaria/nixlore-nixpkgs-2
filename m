From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/activation: merge /bin into /usr
Date: Wed, 03 Aug 2022 17:33:46 +0000
Message-ID: <185040.patch.55391c6e9083@nixpkgs.nixlore.dev>
In-Reply-To: <185040@nixpkgs.nixlore.dev>
References: <185040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185040/commits/55391c6e9083d9775532b67009ba376951778c3a
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the discussion in
https://github.com/NixOS/nixpkgs/issues/184826 and
https://github.com/systemd/systemd/issues/24191,
fix the situation in NixOS by making `/bin` a symbolic link to
`/usr/bin`.

Before migrating existing setups, check that `/bin` only contains `sh`
to avoid deleting things a user might have put in `/bin` (although they
shouldn't have!)

Note that reverting a merged system to an unmerged configuration has no
effect, since `mkdir -p` will succeed if `/bin` is a symlink.
---
 .../development/activation-script.section.md  |  4 +-
 .../development/activation-script.section.xml | 13 ++---
 nixos/modules/config/shells-environment.nix   |  9 ---
 .../system/activation/activation-script.nix   | 58 +++++++++++++------
 4 files changed, 48 insertions(+), 36 deletions(-)

diff --git a/nixos/doc/manual/development/activation-script.section.md b/nixos/doc/manual/development/activation-script.section.md
index 1aee252fddea..6cec4919350f 100644
--- a/nixos/doc/manual/development/activation-script.section.md
+++ b/nixos/doc/manual/development/activation-script.section.md
@@ -57,7 +57,8 @@ There are some snippets NixOS enables by default because disabling them would
 most likely break your system. This section lists a few of them and what they
 do:
 
-- `binsh` creates `/bin/sh` which points to the runtime shell
+- `usrbin` creates `/usr/bin/env` and `/bin/sh` (which points to the runtime
+  shell), with `/bin` being a symbolic link to `/usr/bin`
 - `etc` sets up the contents of `/etc`, this includes systemd units and
   excludes `/etc/passwd`, `/etc/group`, and `/etc/shadow` (which are managed by
   the `users` snippet)
@@ -67,6 +68,5 @@ do:
 - `specialfs` is responsible for mounting filesystems like `/proc` and `sys`
 - `users` creates and removes users and groups by managing `/etc/passwd`,
   `/etc/group` and `/etc/shadow`. This also creates home directories
-- `usrbinenv` creates `/usr/bin/env`
 - `var` creates some directories in `/var` that are not service-specific
 - `wrappers` creates setuid wrappers like `ping` and `sudo`
diff --git a/nixos/doc/manual/from_md/development/activation-script.section.xml b/nixos/doc/manual/from_md/development/activation-script.section.xml
index 981ebf37e60f..56cdc74aeb00 100644
--- a/nixos/doc/manual/from_md/development/activation-script.section.xml
+++ b/nixos/doc/manual/from_md/development/activation-script.section.xml
@@ -79,8 +79,11 @@ system.activationScripts.my-activation-script = {
     <itemizedlist spacing="compact">
       <listitem>
         <para>
-          <literal>binsh</literal> creates <literal>/bin/sh</literal>
-          which points to the runtime shell
+          <literal>usrbin</literal> creates
+          <literal>/usr/bin/env</literal> and <literal>/bin/sh</literal>
+          (which points to the runtime shell), with
+          <literal>/bin</literal> being a symbolic link to
+          <literal>/usr/bin</literal>
         </para>
       </listitem>
       <listitem>
@@ -127,12 +130,6 @@ system.activationScripts.my-activation-script = {
           directories
         </para>
       </listitem>
-      <listitem>
-        <para>
-          <literal>usrbinenv</literal> creates
-          <literal>/usr/bin/env</literal>
-        </para>
-      </listitem>
       <listitem>
         <para>
           <literal>var</literal> creates some directories in
diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index 660b2e1fa4bf..89b10f475967 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -210,15 +210,6 @@ in
         ''}
       '';
 
-    system.activationScripts.binsh = stringAfter [ "stdio" ]
-      ''
-        # Create the required /bin/sh symlink; otherwise lots of things
-        # (notably the system() function) won't work.
-        mkdir -m 0755 -p /bin
-        ln -sfn "${cfg.binsh}" /bin/.sh.tmp
-        mv /bin/.sh.tmp /bin/sh # atomically replace /bin/sh
-      '';
-
   };
 
 }
diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index 88b3ac1d18e8..8b6a8e1e32cd 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -112,13 +112,13 @@ in
       default = {};
 
       example = literalExpression ''
-        { stdio.text =
-          '''
-            # Needed by some programs.
-            ln -sfn /proc/self/fd /dev/fd
-            ln -sfn /proc/self/fd/0 /dev/stdin
-            ln -sfn /proc/self/fd/1 /dev/stdout
-            ln -sfn /proc/self/fd/2 /dev/stderr
+        {
+          example1 = '''
+            # Commands to be run on activation.
+          ''';
+
+          example2 = stringAfter [ "users" ] '''
+            # Commands to be run after users are set up.
           ''';
         }
       '';
@@ -211,8 +211,6 @@ in
 
   config = {
 
-    system.activationScripts.stdio = ""; # obsolete
-
     system.activationScripts.var =
       ''
         # Various log/runtime directories.
@@ -229,16 +227,42 @@ in
         ${pkgs.e2fsprogs}/bin/chattr -f +i /var/empty || true
       '';
 
-    system.activationScripts.usrbinenv = if config.environment.usrbinenv != null
-      then ''
-        mkdir -m 0755 -p /usr/bin
-        ln -sfn ${config.environment.usrbinenv} /usr/bin/.env.tmp
+    # Since programs in NixOS live in the Nix store, there is theoretically
+    # no need for a /usr directory. However, we still need a few paths for
+    # compatibility:
+    # * /usr/bin/env for shebangs
+    # * /bin/sh so that e.g. the system(3) function works
+    # For the latter, we align with the "merged /usr" convention and make
+    # /bin a symbolic link to /usr/bin.
+    system.activationScripts.usrbin = ''
+      mkdir -m 0755 -p /usr/bin
+
+      if [[ ! -L /bin && -d /bin ]]; then
+        # Migrate from the old layout: if /bin is a non-link directory, check
+        # that it only contains /bin/sh and remove it.
+        # TODO: remove this after a few release cycles
+        for f in /bin/*; do
+          if [[ -e $f && $f != /bin/sh ]]; then
+            echo "error: /bin contains files not installed by NixOS"
+            exit 1
+          fi
+        done
+        rm -r /bin
+      fi
+      ln -sfT /usr/bin /bin
+
+      # Create /usr/bin/env
+      ${if config.environment.usrbinenv != null then ''
+        ln -sfT ${config.environment.usrbinenv} /usr/bin/.env.tmp
         mv /usr/bin/.env.tmp /usr/bin/env # atomically replace /usr/bin/env
-      ''
-      else ''
+      '' else ''
         rm -f /usr/bin/env
-        rmdir --ignore-fail-on-non-empty /usr/bin /usr
-      '';
+      ''}
+
+      # Create (/usr)/bin/sh
+      ln -sfT ${config.environment.binsh} /bin/.sh.tmp
+      mv /bin/.sh.tmp /bin/sh # atomically replace /bin/sh
+    '';
 
     system.activationScripts.specialfs =
       ''
