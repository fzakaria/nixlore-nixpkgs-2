From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Support XDG-conformant locations for the nix defexpr
Date: Thu, 18 Nov 2021 17:51:08 +0000
Message-ID: <146515.patch.2ff1ea6c83dd@nixpkgs.nixlore.dev>
In-Reply-To: <146515@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515/commits/2ff1ea6c83dd6b3c7803259454a4274c4339f72a
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref: https://github.com/NixOS/nix/pull/5588
---
 doc/using/configuration.chapter.md            |  6 +++---
 maintainers/scripts/nix-diff.sh               |  8 ++------
 .../scripts/update-channel-branches.sh        | 15 +++++++++++---
 .../manual/configuration/user-mgmt.chapter.md |  2 +-
 .../doc/manual/development/sources.chapter.md | 17 ++++++++--------
 .../configuration/user-mgmt.chapter.xml       |  3 ++-
 .../from_md/development/sources.chapter.xml   | 20 ++++++++++---------
 nixos/modules/installer/cd-dvd/channel.nix    |  1 +
 .../modules/installer/tools/nixos-install.sh  |  1 +
 .../continuous-integration/gitlab-runner.nix  |  2 +-
 nixos/modules/services/misc/nix-daemon.nix    | 13 ++++++++++--
 pkgs/servers/x11/xquartz/default.nix          |  6 +-----
 12 files changed, 55 insertions(+), 39 deletions(-)

diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
index 24d7fa61f90f..b5c1281ded86 100644
--- a/doc/using/configuration.chapter.md
+++ b/doc/using/configuration.chapter.md
@@ -264,7 +264,7 @@ This provides us with some useful documentation for using our packages.  However
 {
   packageOverrides = pkgs: with pkgs; rec {
     myProfile = writeText "my-profile" ''
-      if [ -z "$XDG_DATA_HOME" ]; then XDG_DATA_HOME=$HOME/.local/share; fi
+      XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}
       export PATH=$XDG_DATA_HOME/nix/profile/bin:/nix/var/nix/profiles/default/bin:/sbin:/bin:/usr/sbin:/usr/bin
       export MANPATH=$XDG_DATA_HOME/nix/profile/share/man:/nix/var/nix/profiles/default/share/man:/usr/share/man
     '';
@@ -297,7 +297,7 @@ For this to work fully, you must also have this script sourced when you are logg
 
 ```ShellSession
 #!/bin/sh
-if [ -z "$XDG_DATA_HOME" ]; then XDG_DATA_HOME=$HOME/.local/share; fi
+XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}
 if [ -d $XDG_DATA_HOME/nix/profile/etc/profile.d ]; then
   for i in $XDG_DATA_HOME/nix/profile/etc/profile.d/*.sh; do
     if [ -r $i ]; then
@@ -317,7 +317,7 @@ Configuring GNU info is a little bit trickier than man pages. To work correctly,
 {
   packageOverrides = pkgs: with pkgs; rec {
     myProfile = writeText "my-profile" ''
-      if [ -z "$XDG_DATA_HOME" ]; then XDG_DATA_HOME=$HOME/.local/share; fi
+      XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}
       export PATH=$XDG_DATA_HOME/nix/profile/bin:/nix/var/nix/profiles/default/bin:/sbin:/bin:/usr/sbin:/usr/bin
       export MANPATH=$XDG_DATA_HOME/nix/profile/share/man:/nix/var/nix/profiles/default/share/man:/usr/share/man
       export INFOPATH=$XDG_DATA_HOME/nix/profile/share/info:/nix/var/nix/profiles/default/share/info:/usr/share/info
diff --git a/maintainers/scripts/nix-diff.sh b/maintainers/scripts/nix-diff.sh
index 7b4ab9a4db3f..bfac4317d24a 100755
--- a/maintainers/scripts/nix-diff.sh
+++ b/maintainers/scripts/nix-diff.sh
@@ -81,13 +81,9 @@ if [ -n "$opt_profile" ]; then
         usage_tip
     fi
 else
-    NIX_LINK=$HOME/.nix-profile
+    NIX_LINK="$HOME/.nix-profile"
     if ! [ -e "$NIX_LINK" ]; then
-        if [ -n "$XDG_DATA_HOME" ]; then
-            NIX_LINK="$XDG_DATA_HOME/nix/profile"
-        else
-            NIX_LINK=$HOME/.local/share/nix/profile
-        fi
+        NIX_LINK="${XDG_DATA_HOME:-$HOME/.local/share}/nix/profile"
     fi
     opt_profile=$(readlink "$NIX_LINK")
     if (( $? != 0 )); then
diff --git a/maintainers/scripts/update-channel-branches.sh b/maintainers/scripts/update-channel-branches.sh
index d65cf3ec5f63..dce694da3281 100755
--- a/maintainers/scripts/update-channel-branches.sh
+++ b/maintainers/scripts/update-channel-branches.sh
@@ -66,8 +66,17 @@ if currentSystem=$(nixos-version 2>/dev/null); then
     updateRef current-system "$sha1"
 fi
 
-echo "Fetching channels from $HOME/.nix-defexpr:"
-for revFile in : $(find -L "$HOME/.nix-defexpr/" -maxdepth 4 -name svn-revision); do
+NIX_DEFEXPR="$HOME/.nix-defexpr"
+if ! [ -e "$NIX_DEFEXPR" ]; then
+    if [ -n "$XDG_DATA_HOME" ]; then
+        NIX_DEFEXPR="$XDG_DATA_HOME/nix/defexpr"
+    else
+        NIX_DEFEXPR="$HOME/.local/share/nix/defexpr"
+    fi
+fi
+
+echo "Fetching channels from $NIX_DEFEXPR"
+for revFile in : $(find -L "$NIX_DEFEXPR" -maxdepth 4 -name svn-revision); do
     test "$revFile" = : && continue;
 
     # Deconstruct a path such as, into:
@@ -78,7 +87,7 @@ for revFile in : $(find -L "$HOME/.nix-defexpr/" -maxdepth 4 -name svn-revision)
     #   /home/luke/.nix-defexpr/channels/nixpkgs/svn-revision
     #     channelName = nixpkgs
     #
-    user=${revFile#*.nix-defexpr/channels}
+    user=${revFile#$NIX_DEFEXPR/channels}
     repo=${user#*/}
     repo=${repo%%/*}
     user=${user%%/*}
diff --git a/nixos/doc/manual/configuration/user-mgmt.chapter.md b/nixos/doc/manual/configuration/user-mgmt.chapter.md
index 37990664a8f1..879f8ec11d70 100644
--- a/nixos/doc/manual/configuration/user-mgmt.chapter.md
+++ b/nixos/doc/manual/configuration/user-mgmt.chapter.md
@@ -64,7 +64,7 @@ account named `alice`:
 
 To make all nix tools available to this new user use \`su - USER\` which
 opens a login shell (==shell that loads the profile) for given user.
-This will create the \~/.nix-defexpr symlink. So run:
+This will create the `$XDG_DATA_HOME/nix/defexpr` symlink. So run:
 
 ```ShellSession
 # su - alice -c "true"
diff --git a/nixos/doc/manual/development/sources.chapter.md b/nixos/doc/manual/development/sources.chapter.md
index 88173f7135bd..fd05b9a11d79 100644
--- a/nixos/doc/manual/development/sources.chapter.md
+++ b/nixos/doc/manual/development/sources.chapter.md
@@ -63,15 +63,16 @@ need to tell `nixos-rebuild` about them using the `-I` flag:
 If you want `nix-env` to use the expressions in `/my/sources`, use
 `nix-env -f
   /my/sources/nixpkgs`, or change the default by adding a symlink in
-`~/.nix-defexpr`:
+`$XDG_DATA_HOME/nix/defexpr` (or the legacy `~/.nix-defexpr`):
 
 ```ShellSession
-$ ln -s /my/sources/nixpkgs ~/.nix-defexpr/nixpkgs
+$ ln -s /my/sources/nixpkgs "$XDG_DATA_HOME/nix/defexpr"
 ```
 
-You may want to delete the symlink `~/.nix-defexpr/channels_root` to
-prevent root's NixOS channel from clashing with your own tree (this may
-break the command-not-found utility though). If you want to go back to
-the default state, you may just remove the `~/.nix-defexpr` directory
-completely, log out and log in again and it should have been recreated
-with a link to the root channels.
+You may want to delete the symlink
+`$XDG_DATA_HOME/nix/defexpr/channels_root` to prevent root's NixOS
+channel from clashing with your own tree (this may break the
+command-not-found utility though). If you want to go back to the
+default state, you may just remove the `$XDG_DATA_HOME/nix/defexpr`
+directory completely, log out and log in again and it should have been
+recreated with a link to the root channels.
diff --git a/nixos/doc/manual/from_md/configuration/user-mgmt.chapter.xml b/nixos/doc/manual/from_md/configuration/user-mgmt.chapter.xml
index 06492d5c2512..6306c66b072d 100644
--- a/nixos/doc/manual/from_md/configuration/user-mgmt.chapter.xml
+++ b/nixos/doc/manual/from_md/configuration/user-mgmt.chapter.xml
@@ -74,7 +74,8 @@ users.groups.students.gid = 1000;
   <para>
     To make all nix tools available to this new user use `su - USER`
     which opens a login shell (==shell that loads the profile) for given
-    user. This will create the ~/.nix-defexpr symlink. So run:
+    user. This will create the
+    <literal>$XDG_DATA_HOME/nix/defexpr</literal> symlink. So run:
   </para>
   <programlisting>
 # su - alice -c &quot;true&quot;
diff --git a/nixos/doc/manual/from_md/development/sources.chapter.xml b/nixos/doc/manual/from_md/development/sources.chapter.xml
index aac18c9d06c8..c0f02d8beac3 100644
--- a/nixos/doc/manual/from_md/development/sources.chapter.xml
+++ b/nixos/doc/manual/from_md/development/sources.chapter.xml
@@ -72,19 +72,21 @@ $ git merge origin/nixos-17.03
     If you want <literal>nix-env</literal> to use the expressions in
     <literal>/my/sources</literal>, use
     <literal>nix-env -f /my/sources/nixpkgs</literal>, or change the
-    default by adding a symlink in <literal>~/.nix-defexpr</literal>:
+    default by adding a symlink in
+    <literal>$XDG_DATA_HOME/nix/defexpr</literal> (or the legacy
+    <literal>~/.nix-defexpr</literal>):
   </para>
   <programlisting>
-$ ln -s /my/sources/nixpkgs ~/.nix-defexpr/nixpkgs
+$ ln -s /my/sources/nixpkgs &quot;$XDG_DATA_HOME/nix/defexpr&quot;
 </programlisting>
   <para>
     You may want to delete the symlink
-    <literal>~/.nix-defexpr/channels_root</literal> to prevent root’s
-    NixOS channel from clashing with your own tree (this may break the
-    command-not-found utility though). If you want to go back to the
-    default state, you may just remove the
-    <literal>~/.nix-defexpr</literal> directory completely, log out and
-    log in again and it should have been recreated with a link to the
-    root channels.
+    <literal>$XDG_DATA_HOME/nix/defexpr/channels_root</literal> to
+    prevent root’s NixOS channel from clashing with your own tree (this
+    may break the command-not-found utility though). If you want to go
+    back to the default state, you may just remove the
+    <literal>$XDG_DATA_HOME/nix/defexpr</literal> directory completely,
+    log out and log in again and it should have been recreated with a
+    link to the root channels.
   </para>
 </chapter>
diff --git a/nixos/modules/installer/cd-dvd/channel.nix b/nixos/modules/installer/cd-dvd/channel.nix
index 92164d65e533..be70ff7cbf2e 100644
--- a/nixos/modules/installer/cd-dvd/channel.nix
+++ b/nixos/modules/installer/cd-dvd/channel.nix
@@ -40,6 +40,7 @@ in
         mkdir -p /nix/var/nix/profiles/per-user/root
         ${config.nix.package.out}/bin/nix-env -p /nix/var/nix/profiles/per-user/root/channels \
           -i ${channelSources} --quiet --option build-use-substitutes false
+        # Use a legacy location to stay compatible with old nix
         mkdir -m 0700 -p /root/.nix-defexpr
         ln -s /nix/var/nix/profiles/per-user/root/channels /root/.nix-defexpr/channels
         mkdir -m 0755 -p /var/lib/nixos
diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
index ea9667995e13..2b4eada8f284 100644
--- a/nixos/modules/installer/tools/nixos-install.sh
+++ b/nixos/modules/installer/tools/nixos-install.sh
@@ -178,6 +178,7 @@ if [[ -z $noChannelCopy ]]; then
         nix-env --store "$mountPoint" "${extraBuildFlags[@]}" --extra-substituters "$sub" \
                 -p "$mountPoint"/nix/var/nix/profiles/per-user/root/channels --set "$channelPath" --quiet \
                 "${verbosity[@]}"
+        # Use a legacy defexpr location to stay compatible with old nix
         install -m 0700 -d "$mountPoint"/root/.nix-defexpr
         ln -sfn /nix/var/nix/profiles/per-user/root/channels "$mountPoint"/root/.nix-defexpr/channels
     fi
diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
index d4b8541c6a1b..a20ac4486f0a 100644
--- a/nixos/modules/services/continuous-integration/gitlab-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitlab-runner.nix
@@ -273,7 +273,7 @@ in
               mkdir -p -m 1777 /nix/var/nix/gcroots/per-user
               mkdir -p -m 1777 /nix/var/nix/profiles/per-user
               mkdir -p -m 0755 /nix/var/nix/profiles/per-user/root
-              mkdir -p -m 0700 "$HOME/.nix-defexpr"
+              mkdir -p -m 0700 "$XDG_DATA_HOME/nix/defexpr"
 
               . ''${pkgs.nix}/etc/profile.d/nix.sh
 
diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index 7d6fd92163ba..430143a15059 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -620,8 +620,17 @@ in
 
     environment.extraInit =
       ''
-        if [ -e "$HOME/.nix-defexpr/channels" ]; then
-          export NIX_PATH="$HOME/.nix-defexpr/channels''${NIX_PATH:+:$NIX_PATH}"
+        NIX_DEFEXPR="$HOME/.nix-defexpr"
+        if ! [ -e "$NIX_DEFEXPR" ]; then
+            if [ -n "$XDG_DATA_HOME" ]; then
+                NIX_DEFEXPR="$XDG_DATA_HOME/nix/defexpr"
+            else
+                NIX_DEFEXPR="$HOME/.local/share/nix/defexpr"
+            fi
+        fi
+
+        if [ -e "$NIX_DEFEXPR/channels" ]; then
+          export NIX_PATH="$NIX_DEFEXPR/channels''${NIX_PATH:+:$NIX_PATH}"
         fi
       '';
 
diff --git a/pkgs/servers/x11/xquartz/default.nix b/pkgs/servers/x11/xquartz/default.nix
index 07e93694ab23..69b585452bf7 100644
--- a/pkgs/servers/x11/xquartz/default.nix
+++ b/pkgs/servers/x11/xquartz/default.nix
@@ -40,11 +40,7 @@ let
   installer = writeScript "xquartz-install" ''
     NIX_LINK="$HOME/.nix-profile"
     if ! [ -e "$NIX_LINK" ]; then
-        if [ -n "$XDG_DATA_HOME" ]; then
-            NIX_LINK="$XDG_DATA_HOME/nix/profile"
-        else
-            NIX_LINK="$HOME/.local/share/nix/profile"
-        fi
+        NIX_LINK="''${XDG_DATA_HOME:-$HOME/.local/share}/nix/profile"
     fi
 
     tmpdir=$(/usr/bin/mktemp -d $TMPDIR/xquartz-installer-XXXXXXXX)
