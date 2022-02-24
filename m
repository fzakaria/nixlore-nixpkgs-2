From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] WIP: nixos/mycroft: init
Date: Thu, 24 Feb 2022 00:29:35 +0000
Message-ID: <161596.patch.46a0f4308cd1@nixpkgs.nixlore.dev>
In-Reply-To: <161596@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596/commits/46a0f4308cd1e6ed375184824b773064adf76f58
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/home-automation/mycroft.nix      | 137 ++++++++++++++++++
 2 files changed, 138 insertions(+)
 create mode 100644 nixos/modules/services/home-automation/mycroft.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9aa8817ca517..49f0255ae7e2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -465,6 +465,7 @@
   ./services/hardware/xow.nix
   ./services/home-automation/home-assistant.nix
   ./services/home-automation/zigbee2mqtt.nix
+  ./services/home-automation/mycroft.nix
   ./services/logging/SystemdJournal2Gelf.nix
   ./services/logging/awstats.nix
   ./services/logging/filebeat.nix
diff --git a/nixos/modules/services/home-automation/mycroft.nix b/nixos/modules/services/home-automation/mycroft.nix
new file mode 100644
index 000000000000..4359251a07ae
--- /dev/null
+++ b/nixos/modules/services/home-automation/mycroft.nix
@@ -0,0 +1,137 @@
+{ config
+, lib
+, pkgs
+, ...
+}:
+
+with lib;
+
+let
+  cfg = config.services.mycroft;
+
+  format = pkgs.formats.json {};
+  configFile = format.generate "mycroft.conf" cfg.settings;
+in
+{
+  meta = {
+    buildDocsInSandbox = false;
+    maintainers = teams.mycroft.members;
+  };
+
+  options.services.mycroft = {
+    enable = mkEnableOption "Mycroft, the private and open voice assistant";
+
+    settings = mkOption {
+      default = {};
+      description = ''
+      Configuration options for the <literal>mycroft.conf</literal>.
+
+      Check the <link xlink:href="https://github.com/MycroftAI/mycroft-core/blob/release/${pkgs.mycroft.core.version}/mycroft/configuration/mycroft.conf">example configuration</link> for both possible and default values.
+      '';
+      type = types.submodule {
+        freeformType = format.type;
+        options = {
+          data_dir = mkOption {
+            type = types.str;
+            default = "/var/lib/mycroft";
+            description = ''
+              Path to Mycroft's state directory.
+            '';
+          };
+        };
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users.users.mycroft = {
+      group = "mycroft";
+      home = cfg.settings.data_dir;
+      createHome = true;
+      isSystemUser = true;
+    };
+
+    users.groups.mycroft = {
+    };
+
+    environment.etc."mycroft/mycroft.conf".source = configFile;
+
+    systemd.targets.mycroft = {
+      description = "Mycroft Voice Assistant";
+      after = [
+        "network-online.target"
+      ];
+      wantedBy = [
+        "multi-user.target"
+      ];
+    };
+
+    systemd.services = let
+      commonUnitConfig = name: {
+        description = "Mycroft ${name}";
+        partOf = [
+          "mycroft.target"
+        ];
+        wantedBy = [
+          "mycroft.target"
+        ];
+        restartTriggers = [
+          configFile
+        ];
+      };
+
+      commonServiceConfig = {
+        User = "mycroft";
+        Group = "mycroft";
+        WorkingDirectory = "/var/lib/mycroft";
+      };
+    in
+    {
+      mycroft-messagebus = {
+        serviceConfig = {
+          ExecStart = "${pkgs.mycroft.core}/bin/mycroft-messagebus";
+        } // commonServiceConfig;
+      } // commonUnitConfig "Message Bus";
+
+      mycroft-skills = {
+        requires = [
+          "mycroft-messagebus.service"
+        ];
+        serviceConfig = {
+          ExecStart = "${pkgs.mycroft.core}/bin/mycroft-skills";
+        } // commonServiceConfig;
+      } // commonUnitConfig "Skills";
+
+      mycroft-audio = {
+        requires = [
+          "mycroft-messagebus.service"
+        ];
+        path = with pkgs; [
+          mpg123
+          pulseaudio
+          vorbis-tools
+        ];
+        serviceConfig = {
+          ExecStart = "${pkgs.mycroft.core}/bin/mycroft-audio";
+          SupplementaryGroups = [
+            "audio"
+            "pipewire"
+          ];
+        } // commonServiceConfig;
+      } // commonUnitConfig "Audio Playback";
+
+      mycroft-speech-client = {
+        requires = [
+          "mycroft-messagebus.service"
+        ];
+        serviceConfig = {
+          ExecStart = "${pkgs.mycroft.core}/bin/mycroft-speech-client";
+          SupplementaryGroups = [
+            "audio"
+            "pipewire"
+          ];
+        } // commonServiceConfig;
+      } // commonUnitConfig "Voice capture";
+    };
+  };
+}
