From: "ivanbrennan" <ivan.brennan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/pulseaudio: remove unparsable 32bit config
Date: Sun, 30 Jan 2022 04:11:37 +0000
Message-ID: <157352.patch.a8eafd74f56e@nixpkgs.nixlore.dev>
In-Reply-To: <157352@nixpkgs.nixlore.dev>
References: <157352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157352/commits/a8eafd74f56e8d55bfb3520c591123cf2865482f
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Back in 2014, the following commits patched alsa-lib to support running
apps with 32bit sound on 64bit platforms, and configured
/etc/asound.conf to leverage that support:
ab8ef63ff49dd6276f765cce10d88b3e5b86b837
0c8ad65560fa1df07ea7b7937e02b44b1ce2b498

A recent commit updated alsa-lib (1.2.5.1 -> 1.2.6.1), and removed the
patch, but left the pulseaudio module unchanged, meaning it continued to
generate an etc/asound.conf containing the `libs` field, which alsa-lib
cannot recognize (the patch was providing support for that field).
aeea1bb53b28fc7bbe4583bd21f5bda8b05d5041

As a result, a system whose configuration enables pulseaudio can no
longer run alsa utils, regardless of whether support32Bit is enabled.
E.g.

  $ alsactl monitor default
  alsa-lib control.c:1464:(snd_ctl_open_conf) Unknown field libs
  Cannot open ctl default

  $ speaker-test -t wav -c 2

  speaker-test 1.2.6

  Playback device is default
  Stream parameters are 48000Hz, S16_LE, 2 channels
  WAV file(s)
  ALSA lib pcm.c:2576:(snd_pcm_open_conf) Unknown field libs
  Playback open error: -22,Invalid argument

Once the issue was identified, it was reasoned that the 32bit support is
too niche a use-case to justify patching a system as complex as alsa,
especially in 2022 and with pipewire providing a viable alternative
solution.

Remove the unused (and now unusable) 32bit configuration code from
/etc/asound.conf, so alsa-lib can again parse it and run properly.
---
 nixos/modules/config/pulseaudio.nix | 25 ++++---------------------
 1 file changed, 4 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
index 01555d28b73f..09158e3cae73 100644
--- a/nixos/modules/config/pulseaudio.nix
+++ b/nixos/modules/config/pulseaudio.nix
@@ -17,10 +17,6 @@ let
   binary = "${getBin overriddenPackage}/bin/pulseaudio";
   binaryNoDaemon = "${binary} --daemonize=no";
 
-  # Forces 32bit pulseaudio and alsa-plugins to be built/supported for apps
-  # using 32bit alsa on 64bit linux.
-  enable32BitAlsaPlugins = cfg.support32Bit && stdenv.isx86_64 && (pkgs.pkgsi686Linux.alsa-lib != null && pkgs.pkgsi686Linux.libpulseaudio != null);
-
 
   myConfigFile =
     let
@@ -60,26 +56,22 @@ let
   # Write an /etc/asound.conf that causes all ALSA applications to
   # be re-routed to the PulseAudio server through ALSA's Pulse
   # plugin.
-  alsaConf = writeText "asound.conf" (''
+  alsaConf = writeText "asound.conf" ''
     pcm_type.pulse {
-      libs.native = ${pkgs.alsa-plugins}/lib/alsa-lib/libasound_module_pcm_pulse.so ;
-      ${lib.optionalString enable32BitAlsaPlugins
-     "libs.32Bit = ${pkgs.pkgsi686Linux.alsa-plugins}/lib/alsa-lib/libasound_module_pcm_pulse.so ;"}
+      lib ${pkgs.alsa-plugins}/lib/alsa-lib/libasound_module_pcm_pulse.so ;
     }
     pcm.!default {
       type pulse
       hint.description "Default Audio Device (via PulseAudio)"
     }
     ctl_type.pulse {
-      libs.native = ${pkgs.alsa-plugins}/lib/alsa-lib/libasound_module_ctl_pulse.so ;
-      ${lib.optionalString enable32BitAlsaPlugins
-     "libs.32Bit = ${pkgs.pkgsi686Linux.alsa-plugins}/lib/alsa-lib/libasound_module_ctl_pulse.so ;"}
+      lib ${pkgs.alsa-plugins}/lib/alsa-lib/libasound_module_ctl_pulse.so ;
     }
     ctl.!default {
       type pulse
     }
     ${alsaCfg.extraConfig}
-  '');
+  '';
 
 in {
 
@@ -109,15 +101,6 @@ in {
         '';
       };
 
-      support32Bit = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to include the 32-bit pulseaudio libraries in the system or not.
-          This is only useful on 64-bit systems and currently limited to x86_64-linux.
-        '';
-      };
-
       configFile = mkOption {
         type = types.nullOr types.path;
         description = ''
