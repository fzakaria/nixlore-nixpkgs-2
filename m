From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fontconfig: disable by default
Date: Thu, 24 Sep 2020 08:56:14 +0000
Message-ID: <98629.patch.12075cee2100@nixpkgs.nixlore.dev>
In-Reply-To: <98629@nixpkgs.nixlore.dev>
References: <98629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98629/commits/12075cee21004edb617a83b26999adb556910f80
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can reduce the closure size of headless systems.
---
 nixos/doc/manual/release-notes/rl-2103.xml | 4 +++-
 nixos/modules/config/fonts/fontconfig.nix  | 2 +-
 nixos/modules/programs/sway.nix            | 1 +
 nixos/modules/services/networking/xrdp.nix | 1 +
 nixos/modules/services/ttys/kmscon.nix     | 3 ++-
 nixos/modules/services/wayland/cage.nix    | 2 ++
 nixos/modules/services/x11/xserver.nix     | 1 +
 nixos/tests/fontconfig-default-fonts.nix   | 1 +
 8 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
index eccf2b69dad9..2858c352c837 100644
--- a/nixos/doc/manual/release-notes/rl-2103.xml
+++ b/nixos/doc/manual/release-notes/rl-2103.xml
@@ -59,7 +59,9 @@
 
   <itemizedlist>
    <listitem>
-    <para />
+    <para>
+      Fontconfig is no longer enabled by default. It is enabled by various modules that use fonts (xserver, sway, kmscon, cage, xrdp), but if you have services on a headless server which require fonts (e.g. for rendering images) or use an X server or Wayland compositor independently of the NixOS modules, you may need to set <xref linkend="opt-fonts.fontconfig.enable" /> to <literal>true</literal>.
+    </para>
    </listitem>
   </itemizedlist>
  </section>
diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
index 5b681ca59464..c78db2746a30 100644
--- a/nixos/modules/config/fonts/fontconfig.nix
+++ b/nixos/modules/config/fonts/fontconfig.nix
@@ -253,7 +253,7 @@ in
       fontconfig = {
         enable = mkOption {
           type = types.bool;
-          default = true;
+          default = false;
           description = ''
             If enabled, a Fontconfig configuration file will be built
             pointing to a set of default fonts.  If you don't care about
diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
index 364debddb0f1..5418265eec77 100644
--- a/nixos/modules/programs/sway.nix
+++ b/nixos/modules/programs/sway.nix
@@ -126,6 +126,7 @@ in {
     };
     security.pam.services.swaylock = {};
     hardware.opengl.enable = mkDefault true;
+    fonts.fontconfig.enable = true;
     fonts.enableDefaultFonts = mkDefault true;
     programs.dconf.enable = mkDefault true;
     # To make a Sway session available if a display manager like SDDM is enabled:
diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
index b7dd1c5d99dd..9d5dca83ee44 100644
--- a/nixos/modules/services/networking/xrdp.nix
+++ b/nixos/modules/services/networking/xrdp.nix
@@ -107,6 +107,7 @@ in
       icons.enable = true;
     };
 
+    fonts.fontconfig.enable = true;
     fonts.enableDefaultFonts = mkDefault true;
 
     systemd = {
diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
index dc37f9bee4b3..1cd0775103f1 100644
--- a/nixos/modules/services/ttys/kmscon.nix
+++ b/nixos/modules/services/ttys/kmscon.nix
@@ -78,7 +78,6 @@ in {
       TTYReset=yes
       TTYVHangup=yes
       TTYVTDisallocate=yes
-
       X-RestartIfChanged=false
     '';
 
@@ -95,6 +94,8 @@ in {
       hwaccel
     '';
 
+    fonts.fontconfig.enable = true;
+    fonts.enableDefaultFonts = lib.mkDefault true;
     hardware.opengl.enable = mkIf cfg.hwRender true;
   };
 }
diff --git a/nixos/modules/services/wayland/cage.nix b/nixos/modules/services/wayland/cage.nix
index 14d84c4ce0f9..5a86cdbd388c 100644
--- a/nixos/modules/services/wayland/cage.nix
+++ b/nixos/modules/services/wayland/cage.nix
@@ -88,6 +88,8 @@ in {
 
     hardware.opengl.enable = mkDefault true;
 
+    fonts.fontconfig.enable = true;
+
     systemd.targets.graphical.wants = [ "cage-tty1.service" ];
 
     systemd.defaultUnit = "graphical.target";
diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 0552095ba955..bebf2819ba87 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -814,6 +814,7 @@ in
         ${cfg.extraConfig}
       '';
 
+    fonts.fontconfig.enable = true;
     fonts.enableDefaultFonts = mkDefault true;
 
   };
diff --git a/nixos/tests/fontconfig-default-fonts.nix b/nixos/tests/fontconfig-default-fonts.nix
index 68c6ac9e9c83..e55e8a4953f8 100644
--- a/nixos/tests/fontconfig-default-fonts.nix
+++ b/nixos/tests/fontconfig-default-fonts.nix
@@ -8,6 +8,7 @@ import ./make-test-python.nix ({ lib, ... }:
   ];
 
   machine = { config, pkgs, ... }: {
+    fonts.fontconfig.enable = true;
     fonts.enableDefaultFonts = true; # Background fonts
     fonts.fonts = with pkgs; [
       noto-fonts-emoji
