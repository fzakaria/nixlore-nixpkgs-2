From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP testWaylandHeadless
Date: Sat, 16 Apr 2022 02:08:33 +0000
Message-ID: <168859.patch.380264b24b34@nixpkgs.nixlore.dev>
In-Reply-To: <168859@nixpkgs.nixlore.dev>
References: <168859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168859/commits/380264b24b348e319fae69998225064ab89b5cf7
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'll probably move these testing functions to a new file
---
 .../terminal-emulators/foot/default.nix       |  8 ++++
 pkgs/build-support/trivial-builders.nix       | 39 ++++++++++++++++++-
 pkgs/top-level/stage.nix                      |  2 +-
 3 files changed, 47 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/foot/default.nix b/pkgs/applications/terminal-emulators/foot/default.nix
index 41154cc1034f..d1fe69f3f79b 100644
--- a/pkgs/applications/terminal-emulators/foot/default.nix
+++ b/pkgs/applications/terminal-emulators/foot/default.nix
@@ -24,6 +24,9 @@
 , foot
 , llvmPackages
 , llvmPackages_latest
+# tests
+, testWaylandHeadless
+, sway
 }:
 
 let
@@ -198,6 +201,11 @@ stdenv.mkDerivation rec {
     stimulus-script-is-current = stimulusGenerator.src.overrideAttrs (_: {
       name = "generate-alt-random-writes-${version}.py";
     });
+
+    headless = testWaylandHeadless {
+      package = foot;
+      command = "foot -d error sh -c 'exit'";
+    };
   };
 
   meta = with lib; {
diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 1f9543f808e6..880275793dbc 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, stdenvNoCC, lndir, runtimeShell, shellcheck }:
+{ lib, stdenv, stdenvNoCC, lndir, runtimeShell, shellcheck, sway, dbus, makeFontsConf }:
 
 rec {
 
@@ -821,4 +821,41 @@ rec {
         echo "$output" >&2 && exit 1
       fi
     '';
+
+  testWaylandHeadless =
+    { package,
+      command,
+      enableXwayland ? false,
+    }: runCommand "${package.name}-test-headless-wl" { nativeBuildInputs = [ package sway dbus.daemon ]; } ''
+
+      export HOME=$(mktemp -d)
+      export XDG_RUNTIME_DIR=$HOME/xdg-runtime-dir
+      mkdir -p $XDG_RUNTIME_DIR
+
+      export FONTCONFIG_FILE=${makeFontsConf {
+        fontDirectories = [ ];
+      }}
+
+      export WLR_BACKENDS=headless WLR_LIBINPUT_NO_DEVICES=1 \
+        WLR_RENDERER=pixman WLR_RENDERER_ALLOW_SOFTWARE=1
+
+      cat << EOF > $HOME/test-script.sh
+      ${command} && touch $HOME/worked
+      swaymsg exit
+      EOF
+
+      chmod +x $HOME/test-script.sh
+
+      cat << EOF > $HOME/sway-config
+      ${lib.optionalString (!enableXwayland) "xwayland disable"}
+      exec $HOME/test-script.sh
+      EOF
+
+      dbus-run-session --config-file=${dbus.daemon}/share/dbus-1/session.conf \
+        sway --config $HOME/sway-config
+
+      [ -f $HOME/worked ]
+      touch $out
+    '';
+
 }
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 422a7500516b..a4b8947eb063 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -102,7 +102,7 @@ let
     import ../build-support/trivial-builders.nix {
       inherit lib;
       inherit (self) runtimeShell stdenv stdenvNoCC;
-      inherit (self.pkgsBuildHost) shellcheck;
+      inherit (self.pkgsBuildHost) shellcheck sway dbus makeFontsConf;
       inherit (self.pkgsBuildHost.xorg) lndir;
     };
 
