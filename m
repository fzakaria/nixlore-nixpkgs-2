From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Support XDG-conformant locations for the nix profile
Date: Thu, 18 Nov 2021 17:51:06 +0000
Message-ID: <146515.patch.fb9ee158db8e@nixpkgs.nixlore.dev>
In-Reply-To: <146515@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515/commits/fb9ee158db8e33f14536ae21b3c5d591415f4449
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref: https://github.com/NixOS/nix/pull/5588

This searches in $XDG_DATA_HOME/nix/profile everywhere where
previously we only looked in ~/.nix-profile. This shouldn't break
any compatibility for now. It is highly recommended to use nixpkgs
with these changes if you want to use Nix with the XDG basedir PR, but
not doing so shouldn't result in any dramatic breakage -- in fact,
NixOS is perfectly usable without any user profile.
---
 doc/stdenv/stdenv.chapter.md                  |  2 +-
 doc/using/configuration.chapter.md            | 21 +++++++++++--------
 maintainers/scripts/nix-diff.sh               | 12 +++++++++--
 .../installing-from-other-distro.section.xml  |  2 +-
 .../installing-from-other-distro.section.md   |  2 +-
 nixos/modules/config/users-groups.nix         |  2 ++
 nixos/tests/installer.nix                     |  2 +-
 .../0001-Adjust-get_data_path-for-NixOS.patch |  2 +-
 .../haskell-modules/with-packages-wrapper.nix |  4 ++--
 .../libraries/aqbanking/gwenhywfar.nix        |  5 +++--
 .../libraries/fontconfig/make-fonts-conf.xsl  |  6 +++++-
 pkgs/misc/vim-plugins/vim-utils.nix           |  6 ++++--
 pkgs/servers/x11/xquartz/default.nix          |  9 +++++++-
 pkgs/shells/zsh/zsh-git-prompt/default.nix    |  2 +-
 pkgs/tools/system/incron/default_path.patch   |  6 ++++--
 .../typesetting/tex/tetex/environment.patch   |  8 ++++---
 pkgs/tools/wayland/swayr/icon-paths.patch     | 15 +++++++++++--
 pkgs/top-level/emacs-packages.nix             |  1 +
 18 files changed, 75 insertions(+), 32 deletions(-)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index c108fffd1b01..7a2a03703e82 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -717,7 +717,7 @@ If set to `true`, the standard environment will enable debug information in C/C+
 For example, with GDB, you can add
 
 ```
-set debug-file-directory ~/.nix-profile/lib/debug
+set debug-file-directory ~/.local/share/nix/profile/lib/debug
 ```
 
 to `~/.gdbinit`. GDB will then be able to find debug information installed via `nix-env -i`.
diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
index 932b24237c02..24d7fa61f90f 100644
--- a/doc/using/configuration.chapter.md
+++ b/doc/using/configuration.chapter.md
@@ -204,7 +204,7 @@ Using `packageOverrides`, it is possible to manage packages declaratively. This
 }
 ```
 
-To install it into our environment, you can just run `nix-env -iA nixpkgs.myPackages`. If you want to load the packages to be built from a working copy of `nixpkgs` you just run `nix-env -f. -iA myPackages`. To explore what's been installed, just look through `~/.nix-profile/`. You can see that a lot of stuff has been installed. Some of this stuff is useful some of it isn't. Let's tell Nixpkgs to only link the stuff that we want:
+To install it into our environment, you can just run `nix-env -iA nixpkgs.myPackages`. If you want to load the packages to be built from a working copy of `nixpkgs` you just run `nix-env -f. -iA myPackages`. To explore what's been installed, just look through your user profile (`$XDG_DATA_HOME/nix/profile`, or a legacy location `~/.nix-profile/`). You can see that a lot of stuff has been installed. Some of this stuff is useful some of it isn't. Let's tell Nixpkgs to only link the stuff that we want:
 
 ```nix
 {
@@ -233,7 +233,7 @@ To install it into our environment, you can just run `nix-env -iA nixpkgs.myPack
 
 ### Getting documentation {#sec-getting-documentation}
 
-After building that new environment, look through `~/.nix-profile` to make sure everything is there that we wanted. Discerning readers will note that some files are missing. Look inside `~/.nix-profile/share/man/man1/` to verify this. There are no man pages for any of the Nix tools! This is because some packages like Nix have multiple outputs for things like documentation (see section 4). Let's make Nix install those as well.
+After building that new environment, look through `$XDG_DATA_HOME/nix/profile` (or, as noted above, `~/.nix-profile`) to make sure everything is there that we wanted. Discerning readers will note that some files are missing. Look inside `$XDG_DATA_HOME/nix/profile/share/man/man1/` to verify this. There are no man pages for any of the Nix tools! This is because some packages like Nix have multiple outputs for things like documentation (see section 4). Let's make Nix install those as well.
 
 ```nix
 {
@@ -264,8 +264,9 @@ This provides us with some useful documentation for using our packages.  However
 {
   packageOverrides = pkgs: with pkgs; rec {
     myProfile = writeText "my-profile" ''
-      export PATH=$HOME/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/sbin:/bin:/usr/sbin:/usr/bin
-      export MANPATH=$HOME/.nix-profile/share/man:/nix/var/nix/profiles/default/share/man:/usr/share/man
+      if [ -z "$XDG_DATA_HOME" ]; then XDG_DATA_HOME=$HOME/.local/share; fi
+      export PATH=$XDG_DATA_HOME/nix/profile/bin:/nix/var/nix/profiles/default/bin:/sbin:/bin:/usr/sbin:/usr/bin
+      export MANPATH=$XDG_DATA_HOME/nix/profile/share/man:/nix/var/nix/profiles/default/share/man:/usr/share/man
     '';
     myPackages = pkgs.buildEnv {
       name = "my-packages";
@@ -296,8 +297,9 @@ For this to work fully, you must also have this script sourced when you are logg
 
 ```ShellSession
 #!/bin/sh
-if [ -d $HOME/.nix-profile/etc/profile.d ]; then
-  for i in $HOME/.nix-profile/etc/profile.d/*.sh; do
+if [ -z "$XDG_DATA_HOME" ]; then XDG_DATA_HOME=$HOME/.local/share; fi
+if [ -d $XDG_DATA_HOME/nix/profile/etc/profile.d ]; then
+  for i in $XDG_DATA_HOME/nix/profile/etc/profile.d/*.sh; do
     if [ -r $i ]; then
       . $i
     fi
@@ -315,9 +317,10 @@ Configuring GNU info is a little bit trickier than man pages. To work correctly,
 {
   packageOverrides = pkgs: with pkgs; rec {
     myProfile = writeText "my-profile" ''
-      export PATH=$HOME/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/sbin:/bin:/usr/sbin:/usr/bin
-      export MANPATH=$HOME/.nix-profile/share/man:/nix/var/nix/profiles/default/share/man:/usr/share/man
-      export INFOPATH=$HOME/.nix-profile/share/info:/nix/var/nix/profiles/default/share/info:/usr/share/info
+      if [ -z "$XDG_DATA_HOME" ]; then XDG_DATA_HOME=$HOME/.local/share; fi
+      export PATH=$XDG_DATA_HOME/nix/profile/bin:/nix/var/nix/profiles/default/bin:/sbin:/bin:/usr/sbin:/usr/bin
+      export MANPATH=$XDG_DATA_HOME/nix/profile/share/man:/nix/var/nix/profiles/default/share/man:/usr/share/man
+      export INFOPATH=$XDG_DATA_HOME/nix/profile/share/info:/nix/var/nix/profiles/default/share/info:/usr/share/info
     '';
     myPackages = pkgs.buildEnv {
       name = "my-packages";
diff --git a/maintainers/scripts/nix-diff.sh b/maintainers/scripts/nix-diff.sh
index 0c65e29cf435..7b4ab9a4db3f 100755
--- a/maintainers/scripts/nix-diff.sh
+++ b/maintainers/scripts/nix-diff.sh
@@ -81,9 +81,17 @@ if [ -n "$opt_profile" ]; then
         usage_tip
     fi
 else
-    opt_profile=$(readlink ~/.nix-profile)
+    NIX_LINK=$HOME/.nix-profile
+    if ! [ -e "$NIX_LINK" ]; then
+        if [ -n "$XDG_DATA_HOME" ]; then
+            NIX_LINK="$XDG_DATA_HOME/nix/profile"
+        else
+            NIX_LINK=$HOME/.local/share/nix/profile
+        fi
+    fi
+    opt_profile=$(readlink "$NIX_LINK")
     if (( $? != 0 )); then
-        echo 'error: unable to dereference `~/.nix-profile`' >&2
+        echo 'error: unable to dereference the user profile' >&2
         echo 'specify the profile manually with the `-p` flag' >&2
         usage_tip
     fi
diff --git a/nixos/doc/manual/from_md/installation/installing-from-other-distro.section.xml b/nixos/doc/manual/from_md/installation/installing-from-other-distro.section.xml
index 525531a47813..91b84d85dd48 100644
--- a/nixos/doc/manual/from_md/installation/installing-from-other-distro.section.xml
+++ b/nixos/doc/manual/from_md/installation/installing-from-other-distro.section.xml
@@ -40,7 +40,7 @@
       </para>
       <programlisting>
 $ curl -L https://nixos.org/nix/install | sh
-$ . $HOME/.nix-profile/etc/profile.d/nix.sh # …or open a fresh shell
+$ . $XDG_DATA_HOME/nix/profile/etc/profile.d/nix.sh # …or open a fresh shell
 </programlisting>
       <para>
         More details in the
diff --git a/nixos/doc/manual/installation/installing-from-other-distro.section.md b/nixos/doc/manual/installation/installing-from-other-distro.section.md
index d9060eb89c37..904ce4d47298 100644
--- a/nixos/doc/manual/installation/installing-from-other-distro.section.md
+++ b/nixos/doc/manual/installation/installing-from-other-distro.section.md
@@ -22,7 +22,7 @@ The first steps to all these are the same:
 
     ```ShellSession
     $ curl -L https://nixos.org/nix/install | sh
-    $ . $HOME/.nix-profile/etc/profile.d/nix.sh # …or open a fresh shell
+    $ . $XDG_DATA_HOME/nix/profile/etc/profile.d/nix.sh # …or open a fresh shell
     ```
 
     More details in the [ Nix
diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 629905e60955..c13335cbe907 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -590,6 +590,8 @@ in {
 
     environment.profiles = [
       "$HOME/.nix-profile"
+      "$XDG_DATA_HOME/nix/profile"
+      "$HOME/.local/share/nix/profile"
       "/etc/profiles/per-user/$USER"
     ];
 
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 73dc676ca32d..ca6335f6e4b7 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -160,7 +160,7 @@ let
 
       with subtest("Check whether the channel works"):
           machine.succeed("nix-env -iA nixos.procps >&2")
-          assert ".nix-profile" in machine.succeed("type -tP ps | tee /dev/stderr")
+          assert "nix/profile" in machine.succeed("type -tP ps | tee /dev/stderr")
 
       with subtest(
           "Check that the daemon works, and that non-root users can run builds "
diff --git a/pkgs/applications/misc/ulauncher/0001-Adjust-get_data_path-for-NixOS.patch b/pkgs/applications/misc/ulauncher/0001-Adjust-get_data_path-for-NixOS.patch
index f14d7f718027..b91ae82acfea 100644
--- a/pkgs/applications/misc/ulauncher/0001-Adjust-get_data_path-for-NixOS.patch
+++ b/pkgs/applications/misc/ulauncher/0001-Adjust-get_data_path-for-NixOS.patch
@@ -7,7 +7,7 @@ We construct the ulauncher data path from xdg_data_dirs
 and prevent it from being a nix store path or being xdg_data_home.
 We do this to prevent /nix/store paths being hardcoded to shortcuts.json.
 On NixOS this path will either be /run/current-system/sw/share/ulauncher
-or $HOME/.nix-profile/share/ulauncher if the user used nix-env.
+or $XDG_DATA_HOME/nix/profile/share/ulauncher if the user used nix-env.
 ---
  ulauncher/config.py | 27 ++++++++++++++++++---------
  1 file changed, 18 insertions(+), 9 deletions(-)
diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
index fdcd40fc99b0..566826f8f64f 100644
--- a/pkgs/development/haskell-modules/with-packages-wrapper.nix
+++ b/pkgs/development/haskell-modules/with-packages-wrapper.nix
@@ -26,8 +26,8 @@ assert lib.versionOlder "6.12" ghc.version || ghc.isGhcjs || ghc.isHaLVM;
 # A good way to import the environment set by the wrapper below into
 # your shell is to add the following snippet to your ~/.bashrc:
 #
-#   if [ -e ~/.nix-profile/bin/ghc ]; then
-#     eval $(grep export ~/.nix-profile/bin/ghc)
+#   if [ -e $XDG_DATA_HOME/nix/profile/bin/ghc ]; then
+#     eval $(grep export $XDG_DATA_HOME/nix/profile/bin/ghc)
 #   fi
 
 let
diff --git a/pkgs/development/libraries/aqbanking/gwenhywfar.nix b/pkgs/development/libraries/aqbanking/gwenhywfar.nix
index 64b7aefe8b92..3686cf34bbfa 100644
--- a/pkgs/development/libraries/aqbanking/gwenhywfar.nix
+++ b/pkgs/development/libraries/aqbanking/gwenhywfar.nix
@@ -7,6 +7,7 @@
 , pluginSearchPaths ? [
     "/run/current-system/sw/lib/gwenhywfar/plugins"
     ".nix-profile/lib/gwenhywfar/plugins"
+    "$XDG_DATA_HOME/nix/profile/lib/gwenhywfar/plugins"
   ]
 }:
 
@@ -39,13 +40,13 @@ in stdenv.mkDerivation rec {
     '';
 
   in ''
-    sed -i -e '/GWEN_PathManager_DefinePath.*GWEN_PM_PLUGINDIR/,/^#endif/ {
+    sed -i -e "/GWEN_PathManager_DefinePath.*GWEN_PM_PLUGINDIR/,/^#endif/ {
       /^#if/,/^#endif/ {
         H; /^#endif/ {
           ${lib.concatMapStrings mkSearchPath pluginSearchPaths}
         }
       }
-    }' src/gwenhywfar.c
+    }" src/gwenhywfar.c
 
     # Strip off the effective SO version from the path so that for example
     # "lib/gwenhywfar/plugins/60" becomes just "lib/gwenhywfar/plugins".
diff --git a/pkgs/development/libraries/fontconfig/make-fonts-conf.xsl b/pkgs/development/libraries/fontconfig/make-fonts-conf.xsl
index ed51b62a1d08..bda22446b7f0 100644
--- a/pkgs/development/libraries/fontconfig/make-fonts-conf.xsl
+++ b/pkgs/development/libraries/fontconfig/make-fonts-conf.xsl
@@ -35,10 +35,14 @@
         <xsl:text>&#0010;</xsl:text>
       </xsl:for-each>
 
-      <!-- nix user profile -->
+      <!-- nix user profile (legacy) -->
       <dir>~/.nix-profile/lib/X11/fonts</dir>
       <dir>~/.nix-profile/share/fonts</dir>
 
+      <!-- nix user profile -->
+      <dir prefix="xdg">nix/profile/lib/X11/fonts</dir>
+      <dir prefix="xdg">nix/profile/share/fonts</dir>
+
       <!-- FHS paths for non-NixOS platforms -->
       <dir>/usr/share/fonts</dir>
       <dir>/usr/local/share/fonts</dir>
diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
index 92642016b24a..a7cea8c05daa 100644
--- a/pkgs/misc/vim-plugins/vim-utils.nix
+++ b/pkgs/misc/vim-plugins/vim-utils.nix
@@ -69,8 +69,10 @@ Typical plugin files:
 Vim offers the :h rtp setting which works for most plugins. Thus adding
 this to your .vimrc should make most plugins work:
 
-  set rtp+=~/.nix-profile/share/vim-plugins/youcompleteme
-  " or for p in ["youcompleteme"] | exec 'set rtp+=~/.nix-profile/share/vim-plugins/'.p | endfor
+  set rtp+=~/.local/share/nix/profile/share/vim-plugins/youcompleteme
+  " or for p in ["youcompleteme"] | exec 'set rtp+=~/.local/share/nix/profile/share/vim-plugins/'.p | endfor
+
+(you may need to replace ~/.local/share with whatever your XDG_DATA_HOME is)
 
 which is what the [VAM]/pathogen solutions above basically do.
 
diff --git a/pkgs/servers/x11/xquartz/default.nix b/pkgs/servers/x11/xquartz/default.nix
index ad4d5603a135..07e93694ab23 100644
--- a/pkgs/servers/x11/xquartz/default.nix
+++ b/pkgs/servers/x11/xquartz/default.nix
@@ -38,7 +38,14 @@
 
 let
   installer = writeScript "xquartz-install" ''
-    NIX_LINK=$HOME/.nix-profile
+    NIX_LINK="$HOME/.nix-profile"
+    if ! [ -e "$NIX_LINK" ]; then
+        if [ -n "$XDG_DATA_HOME" ]; then
+            NIX_LINK="$XDG_DATA_HOME/nix/profile"
+        else
+            NIX_LINK="$HOME/.local/share/nix/profile"
+        fi
+    fi
 
     tmpdir=$(/usr/bin/mktemp -d $TMPDIR/xquartz-installer-XXXXXXXX)
     agentName=org.nixos.xquartz.startx.plist
diff --git a/pkgs/shells/zsh/zsh-git-prompt/default.nix b/pkgs/shells/zsh/zsh-git-prompt/default.nix
index 7fb2d7861937..fdfb90f2eef9 100644
--- a/pkgs/shells/zsh/zsh-git-prompt/default.nix
+++ b/pkgs/shells/zsh/zsh-git-prompt/default.nix
@@ -14,7 +14,7 @@
 #
 # Or if installed locally:
 #
-#   source ~/.nix-profile/share/zsh-git-prompt/zshrc.sh
+#   source $XDG_DATA_HOME/nix/profile/share/zsh-git-prompt/zshrc.sh
 #
 # Either way, you then have to set a prompt that incorporates
 # git_super_status, for example:
diff --git a/pkgs/tools/system/incron/default_path.patch b/pkgs/tools/system/incron/default_path.patch
index ae173ea29e62..adb53531a649 100644
--- a/pkgs/tools/system/incron/default_path.patch
+++ b/pkgs/tools/system/incron/default_path.patch
@@ -12,7 +12,7 @@ index 11fd04b..a8681bd 100644
  
  PROC_MAP UserTable::s_procMap;
  
-@@ -597,12 +594,20 @@ void UserTable::RunAsUser(std::string cmd) const
+@@ -597,12 +594,22 @@ void UserTable::RunAsUser(std::string cmd) const
      if (clearenv() != 0)
        goto failed;
  
@@ -20,7 +20,9 @@ index 11fd04b..a8681bd 100644
 +    std::string DEFAULT_PATH;
 +    DEFAULT_PATH += "/run/wrappers/bin:";
 +    DEFAULT_PATH += pwd->pw_dir;
-+    DEFAULT_PATH += "/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/etc/profiles/per-user/";
++    DEFAULT_PATH += "/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/etc/profiles/per-user/:";
++    DEFAULT_PATH += pwd->pw_dir;
++    DEFAULT_PATH += "/.local/share/nix/bin:";
 +    DEFAULT_PATH += pwd->pw_name;
 +    DEFAULT_PATH += "/bin";
 +
diff --git a/pkgs/tools/typesetting/tex/tetex/environment.patch b/pkgs/tools/typesetting/tex/tetex/environment.patch
index 6e652849b773..5943b6d224f7 100644
--- a/pkgs/tools/typesetting/tex/tetex/environment.patch
+++ b/pkgs/tools/typesetting/tex/tetex/environment.patch
@@ -3,7 +3,7 @@ diff -rc --exclude=texmf.in tetex-src-3.0.orig/texk/kpathsea/texmf.in-teTeX tete
 --- tetex-src-3.0/texk/kpathsea/texmf.in-teTeX	2006-01-27 17:38:35.000000000 +0100
 ***************
 *** 104,109 ****
---- 104,115 ----
+--- 104,117 ----
   %   TEXMFCONFIG = @texmf@-config
   TEXMFCONFIG = $HOME/.texmf-config
   
@@ -11,7 +11,9 @@ diff -rc --exclude=texmf.in tetex-src-3.0.orig/texk/kpathsea/texmf.in-teTeX tete
 + % system to add trees during the build of nix-expressions.
 + 
 + % TEXMFNIXHOME, for packages in the user environment.
-+ TEXMFNIXHOME = $HOME/.nix-profile/share/texmf-nix
++ TEXMFNIXHOMELEGACY = $HOME/.nix-profile/share/texmf-nix
++ TEXMFNIXHOME = $XDG_DATA_HOME/nix/profile/share/texmf-nix
++ TEXMFNIXFALLBACK = ~/.local/share/nix/profile/share/texmf-nix
 + 
   % Now, list all the texmf trees. If you have multiple trees you can
   % use shell brace notation, like this:
@@ -29,7 +31,7 @@ diff -rc --exclude=texmf.in tetex-src-3.0.orig/texk/kpathsea/texmf.in-teTeX tete
   %
   % For texconfig to work properly, TEXMFCONGIG and TEXMFVAR should be named
   % explicitly and before all other trees.
-! TEXMF = {!!$TEXMFCONFIG,!!$TEXMFVAR,$TEXMFNIX,$TEXMFHOME,$TEXMFNIXHOME,!!$TEXMFSYSCONFIG,!!$TEXMFSYSVAR,!!$TEXMFMAIN,!!$TEXMFLOCAL,!!$TEXMFDIST}
+! TEXMF = {!!$TEXMFCONFIG,!!$TEXMFVAR,$TEXMFNIX,$TEXMFHOME,$TEXMFNIXHOME,$TEXMFNIXHOMEFALLBACK,$TEXMFNIXHOMELEGACY,!!$TEXMFSYSCONFIG,!!$TEXMFSYSVAR,!!$TEXMFMAIN,!!$TEXMFLOCAL,!!$TEXMFDIST}
   
   % The system trees.  These are the trees that are shared by all the users.
   SYSTEXMF = $TEXMFLOCAL;$TEXMFMAIN;$TEXMFDIST
diff --git a/pkgs/tools/wayland/swayr/icon-paths.patch b/pkgs/tools/wayland/swayr/icon-paths.patch
index 8fafc4c4153c..f18eabdc1d6a 100644
--- a/pkgs/tools/wayland/swayr/icon-paths.patch
+++ b/pkgs/tools/wayland/swayr/icon-paths.patch
@@ -1,8 +1,16 @@
 diff --git a/src/config.rs b/src/config.rs
-index de7d04b..291114b 100644
+index 33bdcaa..5e79283 100644
 --- a/src/config.rs
 +++ b/src/config.rs
-@@ -197,6 +197,12 @@ impl Default for Format {
+@@ -195,6 +195,7 @@ impl Default for Menu {
+
+ impl Default for Format {
+     fn default() -> Self {
++        let data_home = std::env::var("XDG_DATA_HOME").unwrap_or("~/.local/share".to_string());
+         Format {
+             window_format: Some(
+                 "{urgency_start}<b>“{title}”</b>{urgency_end} \
+@@ -214,6 +215,15 @@ impl Default for Format {
              ),
              urgency_end: Some("</span>".to_string()),
              icon_dirs: Some(vec![
@@ -12,6 +20,9 @@ index de7d04b..291114b 100644
 +                "~/.nix-profile/share/icons/hicolor/scalable/apps".to_string(),
 +                "~/.nix-profile/share/icons/hicolor/48x48/apps".to_string(),
 +                "~/.nix-profile/share/pixmaps".to_string(),
++                format!("{}/nix/profile/share/icons/hicolor/scalable/apps", data_home),
++                format!("{}/nix/profile/share/icons/hicolor/48x48/apps", data_home),
++                format!("{}/nix/profile/share/pixmaps", data_home),
                  "/usr/share/icons/hicolor/scalable/apps".to_string(),
                  "/usr/share/icons/hicolor/48x48/apps".to_string(),
                  "/usr/share/pixmaps".to_string(),
diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index ba1ed113ab60..c44bc85a0e21 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -16,6 +16,7 @@
   (add-to-list 'package-directory-list "/run/current-system/sw/share/emacs/site-lisp/elpa")
 
   ;; optional. use this if you install emacs packages to user profiles (with nix-env)
+  (add-to-list 'package-directory-list "~/.local/share/profile/nix/share/emacs/site-lisp/elpa")
   (add-to-list 'package-directory-list "~/.nix-profile/share/emacs/site-lisp/elpa")
 
   (package-initialize)
