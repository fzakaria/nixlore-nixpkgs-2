From: "ralismark" <13449732+ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/rnnoise,nixos/deepfilter: init
Date: Tue, 27 Jun 2023 05:08:50 +0000
Message-ID: <240048.patch.7eca7d794663@nixpkgs.nixlore.dev>
In-Reply-To: <240048@nixpkgs.nixlore.dev>
References: <240048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240048/commits/7eca7d7946633880b523234d585dc91b544dd252
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2311.section.md   |   2 +
 .../services/desktops/pipewire/filter.nix     | 165 ++++++++++++++++++
 .../libraries/deepfilter-ladspa/default.nix   |   2 +-
 3 files changed, 168 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/desktops/pipewire/filter.nix

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 28330764418a..630ddfc8bce5 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -102,6 +102,8 @@
 
 - `services.fail2ban.jails` can now be configured with attribute sets defining settings and filters instead of lines. The stringed options `daemonConfig` and `extraSettings` have respectively been replaced by `daemonSettings` and `jails.DEFAULT.settings` which use attribute sets.
 
+- The modules `services.pipewire.deepfilter` and `services.pipewire.rnnoise` have been added, for using [DeepFilterNet](https://github.com/Rikorose/DeepFilterNet) and [RNNoise](https://github.com/werman/noise-suppression-for-voice) with PipeWire.
+
 - The module [services.ankisyncd](#opt-services.ankisyncd.package) has been switched to [anki-sync-server-rs](https://github.com/ankicommunity/anki-sync-server-rs) from the old python version, which was difficult to update, had not been updated in a while, and did not support recent versions of anki.
 Unfortunately all servers supporting new clients (newer version of anki-sync-server, anki's built in sync server and this new rust package) do not support the older sync protocol that was used in the old server, so such old clients will also need updating and in particular the anki package in nixpkgs is also being updated in this release.
 The module update takes care of the new config syntax and the data itself (user login and cards) are compatible, so users of the module will be able to just log in again after updating both client and server without any extra action.
diff --git a/nixos/modules/services/desktops/pipewire/filter.nix b/nixos/modules/services/desktops/pipewire/filter.nix
new file mode 100644
index 000000000000..595b605635a2
--- /dev/null
+++ b/nixos/modules/services/desktops/pipewire/filter.nix
@@ -0,0 +1,165 @@
+# pipewire filters
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  pwcfg = config.services.pipewire;
+
+  makeFilterChainConf = args: generators.toJSON {} {
+    "context.properties" = {
+      "log.level" = 0;
+    };
+    "context.spa-libs" = {
+      "audio.convert.*" = "audioconvert/libspa-audioconvert";
+      "support.*" = "support/libspa-support";
+    };
+
+    "context.modules" = [
+      {
+        name = "libpipewire-module-rtkit";
+        args = {
+          #"nice.level"   = -11;
+          #"rt.prio"      = 88;
+          #"rt.time.soft" = 2000000;
+          #"rt.time.hard" = 2000000;
+        };
+        flags = [ "ifexists" "nofail" ];
+      }
+      { name = "libpipewire-module-protocol-native"; }
+      { name = "libpipewire-module-client-node"; }
+      { name = "libpipewire-module-adapter"; }
+
+      {
+        name = "libpipewire-module-filter-chain";
+        inherit args;
+      }
+    ];
+  };
+
+  makeConfig = { name, description, conf }: let
+    unit = {
+      inherit description;
+
+      wantedBy = [ "pipewire.service" ];
+      bindsTo = [ "pipewire.service" ];
+      after = [ "pipewire.service" ];
+
+      script = "exec ${pwcfg.package}/bin/pipewire -c ${pkgs.writeText "filter-chain.conf" conf}";
+    };
+  in {
+    systemd.services.${name} = unit // { enable = pwcfg.systemWide; };
+    systemd.user.services.${name} = unit // { enable = !pwcfg.systemWide; };
+  };
+
+in
+{
+  options.services.pipewire = {
+    deepfilter = {
+      enable = mkEnableOption "deepfilter plugin for pipewire";
+
+      attenuationLimit = mkOption {
+        type = types.numbers.between 0 100;
+        default = 100;
+        # from <https://github.com/Rikorose/DeepFilterNet/blob/f96e8366f222776bcb31d0725bdbacc814220412/ladspa/filter-chain-configs/deepfilter-mono-source.conf#L17-L19>
+        description = ''
+          Decibels. You may limit the noise attenuation (i.e. don't reduce all
+          noise) by setting this option to a smaller value. For little noise
+          reduction, try 6-12, for medium noise reduction 18-24 dB. 100 dB
+          means no attenuation limit.
+        '';
+      };
+    };
+    rnnoise = {
+      enable = mkEnableOption "rnnoise plugin for pipewire";
+
+      vadThreshold = mkOption {
+        type = types.numbers.between 0 100;
+        default = 50;
+        description = ''
+          Percentage. If probability of sound being a voice is lower than this
+          threshold - it will be silenced. In most cases the threshold between
+          85% - 95% would be fine. Without the VAD some loud noises may still
+          be a bit audible when there is no voice.
+        '';
+      };
+      vadGradePeriod = mkOption {
+        type = types.numbers.nonnegative;
+        default = 200;
+        description = ''
+          Milliseconds. For how long after the last voice detection the output
+          won't be silenced. This helps when ends of words/sentences are being
+          cut off.
+        '';
+      };
+      retroactiveVadGradePeriod = mkOption {
+        type = types.numbers.nonnegative;
+        default = 0;
+        description = ''
+          Milliseconds. Similar to vadGradePeriod but for starts of
+          words/sentences. This introduces latency!
+        '';
+      };
+    };
+  };
+
+  config = mkMerge [
+    (mkIf pwcfg.deepfilter.enable (makeConfig {
+      name = "pipewire-deepfilter";
+      description = "DeepFilter plugin for pipewire";
+      # based on https://github.com/Rikorose/DeepFilterNet/blob/main/ladspa/filter-chain-configs/deepfilter-mono-source.conf
+      conf = makeFilterChainConf {
+        "node.description" = "DeepFilter Noise Canceling Source";
+        "media.name" = "DeepFilter Noise Canceling Source";
+        "filter.graph".nodes = [ {
+          type = "ladspa";
+          name = "DeepFilter Mono";
+          plugin = "${pkgs.deepfilter-ladspa}/lib/ladspa/libdeep_filter_ladspa.so";
+          label = "deep_filter_mono";
+          control = {
+            "Attenuation Limit (dB)" = pwcfg.deepfilter.attenuationLimit;
+          };
+        } ];
+        "audio.rate" = 48000;
+        "audio.position" = ["FL"];
+        "capture.props" = {
+          "node.passive" = true;
+        };
+        "playback.props" = {
+          "media.class" = "Audio/Source";
+        };
+      };
+    }))
+
+    (mkIf pwcfg.rnnoise.enable (makeConfig {
+      name = "pipewire-rnnoise";
+      description = "RNNoise plugin for pipewire";
+      # based on https://github.com/werman/noise-suppression-for-voice#pipewire
+      conf = makeFilterChainConf {
+        "node.description" = "Noise Cancelling source";
+        "media.name" = "Noise Cancelling source";
+        "filter.graph".nodes = [ {
+          type = "ladspa";
+          name = "rnnoise";
+          plugin = "${pkgs.rnnoise-plugin}/lib/ladspa/librnnoise_ladspa.so";
+          label = "noise_suppressor_mono";
+          control = {
+            "VAD Threshold (%)" = pwcfg.rnnoise.vadThreshold;
+            "VAD Grace Period (ms)" = pwcfg.rnnoise.vadGradePeriod;
+            "Retroactive VAD Grace (ms)" = pwcfg.rnnoise.retroactiveVadGradePeriod;
+          };
+        } ];
+        "capture.props" = {
+          "node.name" = "capture.rnnoise_source";
+          "node.passive" = true;
+          "audio.rate" = 48000;
+        };
+        "playback.props" = {
+          "node.name" = "rnnoise_soure";
+          "media.class" = "Audio/Source";
+          "audio.rate" = 48000;
+        };
+      };
+    }))
+  ];
+}
diff --git a/pkgs/development/libraries/deepfilter-ladspa/default.nix b/pkgs/development/libraries/deepfilter-ladspa/default.nix
index e162f7745bd9..ab7587ee6125 100644
--- a/pkgs/development/libraries/deepfilter-ladspa/default.nix
+++ b/pkgs/development/libraries/deepfilter-ladspa/default.nix
@@ -11,7 +11,7 @@ rustPlatform.buildRustPackage rec {
     owner = "Rikorose";
     repo = "DeepFilterNet";
     rev = "v${version}";
-    hash = "sha256-+RngJjMtHQC91ctIgHALHss7qSB9pBYLNehKaTOwNTA=";
+    hash = "sha256-i/q/i/Mhy+h+n41A0gFiwobehl+3Owc3hWfe0tIoLzA=";
   };
 
   cargoLock = {
