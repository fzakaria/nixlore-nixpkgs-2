From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] pantheon.switchboard-plug-parental-controls: 8.0.1 -> 8.0.2
Date: Sun, 13 Dec 2026 09:23:54 +0000
Message-ID: <601757.patch.407489d8294c@nixpkgs.nixlore.dev>
In-Reply-To: <601757@nixpkgs.nixlore.dev>
References: <601757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601757/commits/407489d8294cd01e5613d510cd2f4a401ab451eb
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/switchboard-plug-parental-controls/compare/8.0.1...8.0.2
---
 .../services/desktop-managers/pantheon.nix    |  5 ++++
 .../parental-controls/default.nix             | 23 +++++--------------
 2 files changed, 11 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/pantheon.nix b/nixos/modules/services/desktop-managers/pantheon.nix
index 7cfcb21454e0..24fa8fb8a1ff 100644
--- a/nixos/modules/services/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/desktop-managers/pantheon.nix
@@ -383,6 +383,11 @@ in
       services.dbus.packages = [ pkgs.pantheon.switchboard-plug-parental-controls ];
 
       systemd.packages = [ pkgs.pantheon.switchboard-plug-parental-controls ];
+
+      systemd.user.services."pantheon-parental-controls-client" = {
+        wantedBy = [ "gnome-session-initialized.target" ];
+        environment.PATH = lib.mkForce null;
+      };
     })
   ];
 }
diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/parental-controls/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/parental-controls/default.nix
index 273b45ab2d1c..7f2cdc8aef57 100644
--- a/pkgs/desktops/pantheon/apps/switchboard-plugs/parental-controls/default.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard-plugs/parental-controls/default.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   gettext,
   gtk4,
   meson,
@@ -27,27 +26,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "switchboard-plug-parental-controls";
-  version = "8.0.1";
+  version = "8.0.2";
 
   src = fetchFromGitHub {
     owner = "elementary";
-    repo = "switchboard-plug-parental-controls";
+    repo = "settings-screentime-limits";
     tag = finalAttrs.version;
-    hash = "sha256-yxQZSbbtWP0+gMu4cZt4bKZC7z8iZILAILYnn9ExnJY=";
+    hash = "sha256-K/avADheXgGOy+IbyuIGbRdqqcgxbBXlyJVLXSuBYp0=";
   };
 
   patches = [
-    # Change default config file path and separate default and run-time config file
-    # https://github.com/elementary/switchboard-plug-parental-controls/pull/206
-    (fetchpatch {
-      url = "https://github.com/elementary/switchboard-plug-parental-controls/commit/1e5a08c1c3b0a5503e9d3f6858047d53ed8188f7.patch";
-      hash = "sha256-daP/nBmrUw8b3UytIZz3bKdM+lIgAIQ/DJP0h9sdXmc=";
-    })
-    (fetchpatch {
-      url = "https://github.com/elementary/switchboard-plug-parental-controls/commit/51f027657616a5d4a6bd24478a5b94fad12edb95.patch";
-      hash = "sha256-JOogF1ychF7MAJdrKT4eiUgM8+Y7CN9nxnRNidRoMOk=";
-    })
-
     # See the nixos/lightdm module for corresponding PAM files.
     # Since we override conffile path we need to create time.conf ourselves.
     ./create-pam-time-conf.patch
@@ -84,7 +72,8 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags = [
     # For /var/lib/pantheon-parental-controls/daemon.conf
     "-Dsharedstatedir=/var/lib"
-    "-Dsystemdunitdir=${placeholder "out"}/etc/systemd/system"
+    "-Dsystemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
+    "-Dsystemduserunitdir=${placeholder "out"}/lib/systemd/user"
   ];
 
   preFixup = ''
@@ -98,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Switchboard Screen Time & Limits Plug";
-    homepage = "https://github.com/elementary/switchboard-plug-parental-controls";
+    homepage = "https://github.com/elementary/settings-screentime-limits";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     teams = [ lib.teams.pantheon ];
