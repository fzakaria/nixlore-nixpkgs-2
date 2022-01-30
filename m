From: "ivanbrennan" <ivan.brennan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] remove references to pulseaudio.support32Bit
Date: Sun, 30 Jan 2022 04:11:38 +0000
Message-ID: <157352.patch.bdf62820eac6@nixpkgs.nixlore.dev>
In-Reply-To: <157352@nixpkgs.nixlore.dev>
References: <157352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157352/commits/bdf62820eac64e9b06d6ec7d001d2398970f4790
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As described in the previous commit, this option was removed. Remove
references to it, and produce etc/asound.conf files that alsa-lib is
able to parse.
---
 nixos/modules/programs/steam.nix                   |  3 ---
 nixos/modules/services/audio/jack.nix              | 14 +-------------
 .../desktops/pipewire/pipewire-media-session.nix   |  3 ---
 .../services/desktops/pipewire/pipewire.nix        | 12 ++----------
 nixos/tests/installed-tests/pipewire.nix           |  1 -
 nixos/tests/pulseaudio.nix                         |  1 -
 pkgs/games/steam/fhsenv.nix                        |  1 -
 7 files changed, 3 insertions(+), 32 deletions(-)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index ff4deba2bf0a..2bde9a099927 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -39,9 +39,6 @@ in {
       driSupport32Bit = true;
     };
 
-    # optionally enable 32bit pulseaudio support if pulseaudio is enabled
-    hardware.pulseaudio.support32Bit = config.hardware.pulseaudio.enable;
-
     hardware.steam-hardware.enable = true;
 
     environment.systemPackages = [ steam steam.run ];
diff --git a/nixos/modules/services/audio/jack.nix b/nixos/modules/services/audio/jack.nix
index 84fc9957b879..cf5c0ab80a3f 100644
--- a/nixos/modules/services/audio/jack.nix
+++ b/nixos/modules/services/audio/jack.nix
@@ -8,8 +8,6 @@ let
   pcmPlugin = cfg.jackd.enable && cfg.alsa.enable;
   loopback = cfg.jackd.enable && cfg.loopback.enable;
 
-  enable32BitAlsaPlugins = cfg.alsa.support32Bit && pkgs.stdenv.isx86_64 && pkgs.pkgsi686Linux.alsa-lib != null;
-
   umaskNeeded = versionOlder cfg.jackd.package.version "1.9.12";
   bridgeNeeded = versionAtLeast cfg.jackd.package.version "1.9.12";
 in {
@@ -62,14 +60,6 @@ in {
             Route audio to/from generic ALSA-using applications using ALSA JACK PCM plugin.
           '';
         };
-
-        support32Bit = mkOption {
-          type = types.bool;
-          default = false;
-          description = ''
-            Whether to support sound for 32-bit ALSA applications on 64-bit system.
-          '';
-        };
       };
 
       loopback = {
@@ -129,9 +119,7 @@ in {
     (mkIf pcmPlugin {
       sound.extraConfig = ''
         pcm_type.jack {
-          libs.native = ${pkgs.alsa-plugins}/lib/alsa-lib/libasound_module_pcm_jack.so ;
-          ${lib.optionalString enable32BitAlsaPlugins
-          "libs.32Bit = ${pkgs.pkgsi686Linux.alsa-plugins}/lib/alsa-lib/libasound_module_pcm_jack.so ;"}
+          lib ${pkgs.alsa-plugins}/lib/alsa-lib/libasound_module_pcm_jack.so ;
         }
         pcm.!default {
           @func getenv
diff --git a/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix b/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix
index f7a03a4a3eaf..d7ead0464fd8 100644
--- a/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix
+++ b/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix
@@ -6,9 +6,6 @@ with lib;
 let
   json = pkgs.formats.json {};
   cfg = config.services.pipewire.media-session;
-  enable32BitAlsaPlugins = cfg.alsa.support32Bit
-                           && pkgs.stdenv.isx86_64
-                           && pkgs.pkgsi686Linux.pipewire != null;
 
   # Use upstream config files passed through spa-json-dump as the base
   # Patched here as necessary for them to work with this module
diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
index c3cfd46e61c2..fea4424de155 100644
--- a/nixos/modules/services/desktops/pipewire/pipewire.nix
+++ b/nixos/modules/services/desktops/pipewire/pipewire.nix
@@ -6,9 +6,6 @@ with lib;
 let
   json = pkgs.formats.json {};
   cfg = config.services.pipewire;
-  enable32BitAlsaPlugins = cfg.alsa.support32Bit
-                           && pkgs.stdenv.isx86_64
-                           && pkgs.pkgsi686Linux.pipewire != null;
 
   # The package doesn't output to $out/lib/pipewire directly so that the
   # overlays can use the outputs to replace the originals in FHS environments.
@@ -115,7 +112,6 @@ in {
 
       alsa = {
         enable = mkEnableOption "ALSA support";
-        support32Bit = mkEnableOption "32-bit ALSA support on 64-bit systems";
       };
 
       jack = {
@@ -186,14 +182,10 @@ in {
     environment.etc."alsa/conf.d/49-pipewire-modules.conf" = mkIf cfg.alsa.enable {
       text = ''
         pcm_type.pipewire {
-          libs.native = ${cfg.package.lib}/lib/alsa-lib/libasound_module_pcm_pipewire.so ;
-          ${optionalString enable32BitAlsaPlugins
-            "libs.32Bit = ${pkgs.pkgsi686Linux.pipewire.lib}/lib/alsa-lib/libasound_module_pcm_pipewire.so ;"}
+          lib ${cfg.package.lib}/lib/alsa-lib/libasound_module_pcm_pipewire.so ;
         }
         ctl_type.pipewire {
-          libs.native = ${cfg.package.lib}/lib/alsa-lib/libasound_module_ctl_pipewire.so ;
-          ${optionalString enable32BitAlsaPlugins
-            "libs.32Bit = ${pkgs.pkgsi686Linux.pipewire.lib}/lib/alsa-lib/libasound_module_ctl_pipewire.so ;"}
+          lib ${cfg.package.lib}/lib/alsa-lib/libasound_module_ctl_pipewire.so ;
         }
       '';
     };
diff --git a/nixos/tests/installed-tests/pipewire.nix b/nixos/tests/installed-tests/pipewire.nix
index b04265658fcf..b92bd8283ee0 100644
--- a/nixos/tests/installed-tests/pipewire.nix
+++ b/nixos/tests/installed-tests/pipewire.nix
@@ -9,7 +9,6 @@ makeInstalledTest {
       pulse.enable = true;
       jack.enable = true;
       alsa.enable = true;
-      alsa.support32Bit = true;
     };
   };
 }
diff --git a/nixos/tests/pulseaudio.nix b/nixos/tests/pulseaudio.nix
index 4e2ce679acd7..155b1115eb51 100644
--- a/nixos/tests/pulseaudio.nix
+++ b/nixos/tests/pulseaudio.nix
@@ -33,7 +33,6 @@ let
             imports = [ ./common/wayland-cage.nix ];
             hardware.pulseaudio = {
               enable = true;
-              support32Bit = true;
               inherit systemWide;
             };
 
diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index 8c379959ad8b..a8d49938b8f2 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -299,7 +299,6 @@ in buildFHSUserEnv rec {
     and then run \`sudo nixos-rebuild switch\`:
     {
       hardware.opengl.driSupport32Bit = true;
-      hardware.pulseaudio.support32Bit = true;
     }
     **
     EOF
