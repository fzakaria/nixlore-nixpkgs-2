From: "Jonas Grosse-Holz" <aber@der-b.art>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/mpdscheduler: init at 1.0.0
Date: Mon, 31 Aug 2020 14:25:00 +0000
Message-ID: <96838.patch.9562047102fc@nixpkgs.nixlore.dev>
In-Reply-To: <96838@nixpkgs.nixlore.dev>
References: <96838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96838/commits/9562047102fc47f8f973e9b0f2bb0b55a84dc221
X-GitHub-Login: AberDerBart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/audio/mpdscheduler.nix | 58 +++++++++++++++++++
 2 files changed, 59 insertions(+)
 create mode 100644 nixos/modules/services/audio/mpdscheduler.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index aee1fdb368d3..b6db376f6b05 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -223,6 +223,7 @@
   ./services/audio/squeezelite.nix
   ./services/audio/spotifyd.nix
   ./services/audio/ympd.nix
+  ./services/audio/mpdscheduler.nix
   ./services/backup/automysqlbackup.nix
   ./services/backup/bacula.nix
   ./services/backup/borgbackup.nix
diff --git a/nixos/modules/services/audio/mpdscheduler.nix b/nixos/modules/services/audio/mpdscheduler.nix
new file mode 100644
index 000000000000..d83901edbc99
--- /dev/null
+++ b/nixos/modules/services/audio/mpdscheduler.nix
@@ -0,0 +1,58 @@
+{ config, lib, pkgs, ... }:
+with lib;
+let
+  cfg = config.services.mpdscheduler;
+in {
+  options.services.mpdscheduler = {
+    enable = mkEnableOption "mpdscheduler service";
+    host = mkOption {
+      type = types.str;
+      description = "The mpd host to connect to.";
+      default = "localhost";
+      example = "mpdHost.local";
+    };
+    port = mkOption {
+      type = types.port;
+      description = "The mpd tcp port to connect to.";
+      default = 6600;
+    };
+    additionalChannels = mkOption {
+      type = types.bool;
+      default = true;
+      description = "Whether the 'alarm', 'sleep' and 'cancel' channels shall be used in addition to the 'scheduler' channel.";
+    };
+    fadeTime = mkOption {
+      type = types.ints.unsigned;
+      default = 30;
+      description = "Alarm/sleep fade time in seconds.";
+      example = 15;
+    };
+    maxVolume = mkOption {
+      type = types.ints.between 0 100;
+      default = 100;
+      description = "The volume to wake at in percent.";
+      example = 50;
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.mpdscheduler = {
+      wantedBy = [ "multi-user.target" ];
+      environment = {
+        MPD_HOST = cfg.host;
+        MPD_PORT = "${toString cfg.port}";
+        MPDSCHEDULER_FADE_TIME = "${toString cfg.fadeTime}";
+        MPDSCHEDULER_MAX_VOLUME = "${toString cfg.maxVolume}";
+        MPDSCHEDULER_ADDITIONAL_CHANNELS = if cfg.additionalChannels then "1" else "0";
+      };
+      after = [
+        "network.target"
+        (mkIf (cfg.host == "localhost") "mpd.service")
+      ];
+      serviceConfig.ExecStart = "${pkgs.mpdscheduler}/bin/mpdscheduler";
+    };
+  };
+
+  meta.maintainers = [ maintainers.aberDerBart ];
+}
+
