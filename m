From: "LoveIsGrief" <loveisgrief@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] x11: Source startup files for various shells
Date: Sat, 20 Aug 2022 17:24:11 +0000
Message-ID: <187620.patch.a85dfbaaf116@nixpkgs.nixlore.dev>
In-Reply-To: <187620@nixpkgs.nixlore.dev>
References: <187620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187620/commits/a85dfbaaf116f474e9d35ff49079b0a7926e9af5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reusing https://github.com/sddm/sddm/blob/v0.19.0/data/scripts/Xsession#L8-L51 xsession-wrapper is made a little more shell inclusive.
It now assumes that sh is present (which should always be the case) and sources the documented startup files for each shell.

Additionally, the test style was changed from `test -....` to `[ -... ]` to fit with the code from SDDM.

Related to #187191
---
 .../services/x11/display-managers/default.nix | 76 +++++++++++++++----
 1 file changed, 60 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index 03bf5d1cd2da..5537fe4578cd 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -30,22 +30,66 @@ let
   # file provided by services.xserver.displayManager.sessionData.wrapper
   xsessionWrapper = pkgs.writeScript "xsession-wrapper"
     ''
-      #! ${pkgs.bash}/bin/bash
-
-      # Shared environment setup for graphical sessions.
-
-      . /etc/profile
-      if test -f ~/.profile; then
-          source ~/.profile
-      fi
+      #!/bin/sh
+      # Parts of this file are extracted from:
+      #   - kde-workspace (kdm/kfrontend/genkdmconf.c)
+      #     Copyright (C) 2001-2005 Oswald Buddenhagen <ossi@kde.org>
+      #   - sddm (data/scripts/Xsession)
+      #     Copyright (C) 2016 Pier Luigi Fiorini <pierluigi.fiorini@gmail.com>
+
+      # Here we source the different dot files of each shell
+      # We try to have the same environment in the TTY and graphical session
+      # Note that the respective logout scripts are not sourced.
+      case $SHELL in
+        */bash)
+          [ -z "$BASH" ] && exec $SHELL $0 "$@"
+          set +o posix
+          [ -f /etc/profile ] && . /etc/profile
+          if [ -f $HOME/.bash_profile ]; then
+            . $HOME/.bash_profile
+          elif [ -f $HOME/.bash_login ]; then
+            . $HOME/.bash_login
+          elif [ -f $HOME/.profile ]; then
+            . $HOME/.profile
+          fi
+          ;;
+      */zsh)
+          [ -z "$ZSH_NAME" ] && exec $SHELL $0 "$@"
+          [ -d /etc/zsh ] && zdir=/etc/zsh || zdir=/etc
+          zhome=${ZDOTDIR:-$HOME}
+          # zshenv is always sourced automatically.
+          [ -f $zdir/zprofile ] && . $zdir/zprofile
+          [ -f $zhome/.zprofile ] && . $zhome/.zprofile
+          [ -f $zdir/zlogin ] && . $zdir/zlogin
+          [ -f $zhome/.zlogin ] && . $zhome/.zlogin
+          emulate -R sh
+          ;;
+        */csh|*/tcsh)
+          # [t]cshrc is always sourced automatically.
+          # Note that sourcing csh.login after .cshrc is non-standard.
+          xsess_tmp=$(mktemp /tmp/xsess-env-XXXXXX)
+          $SHELL -c "if (-f /etc/csh.login) source /etc/csh.login; if (-f ~/.login) source ~/.login; /bin/sh -c 'export -p' >! $xsess_tmp"
+          . $xsess_tmp
+          rm -f $xsess_tmp
+          ;;
+        */fish)
+          xsess_tmp=$(mktemp /tmp/xsess-env-XXXXXX)
+          $SHELL --login -c "/bin/sh -c 'export -p' > $xsess_tmp"
+          . $xsess_tmp
+          rm -f $xsess_tmp
+          ;;
+        *) # Plain sh, ksh, and anything we do not know.
+          [ -f /etc/profile ] && . /etc/profile
+          [ -f $HOME/.profile ] && . $HOME/.profile
+          ;;
+      esac
+
+      # X also allows initialising an environment for graphical sessions only
+      [ -f /etc/xprofile ] && . /etc/xprofile
+      [ -f $HOME/.xprofile ] && . $HOME/.xprofile
 
       cd "$HOME"
 
-      # Allow the user to execute commands at the beginning of the X session.
-      if test -f ~/.xprofile; then
-          source ~/.xprofile
-      fi
-
       ${optionalString cfg.displayManager.job.logToJournal ''
         if [ -z "$_DID_SYSTEMD_CAT" ]; then
           export _DID_SYSTEMD_CAT=1
@@ -59,9 +103,9 @@ let
 
       # Load X defaults. This should probably be safe on wayland too.
       ${xorg.xrdb}/bin/xrdb -merge ${xresourcesXft}
-      if test -e ~/.Xresources; then
+      if [ -e ~/.Xresources ]; then
           ${xorg.xrdb}/bin/xrdb -merge ~/.Xresources
-      elif test -e ~/.Xdefaults; then
+      elif [ -e ~/.Xdefaults ]; then
           ${xorg.xrdb}/bin/xrdb -merge ~/.Xdefaults
       fi
 
@@ -94,7 +138,7 @@ let
       /run/current-system/systemd/bin/systemctl --user start graphical-session.target
 
       # Allow the user to setup a custom session type.
-      if test -x ~/.xsession; then
+      if [ -x ~/.xsession]; then
           eval exec ~/.xsession "$@"
       fi
 
