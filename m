From: "Simon Bruder" <simon@sbruder.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] nixos/vosk: init
Date: Fri, 16 Sep 2022 13:50:14 +0000
Message-ID: <191497.patch.5c301475fca3@nixpkgs.nixlore.dev>
In-Reply-To: <191497@nixpkgs.nixlore.dev>
References: <191497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191497/commits/5c301475fca3cdd239bf159a2ad6565fbe3cc0b7
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2211.section.xml |  7 ++
 .../manual/release-notes/rl-2211.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/audio/vosk.nix         | 89 +++++++++++++++++++
 4 files changed, 99 insertions(+)
 create mode 100644 nixos/modules/services/audio/vosk.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index 931361984139..ee099751000a 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -256,6 +256,13 @@
           <link linkend="opt-services.dolibarr.enable">services.dolibarr</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://alphacephei.com/vosk/">vosk</link>,
+          an offline speech recognition service. Available as
+          <link linkend="opt-services.vosk.enable">services.vosk</link>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <link xlink:href="https://www.expressvpn.com">expressvpn</link>,
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index ecebaae0d258..191d8328926a 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -92,6 +92,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [Dolibarr](https://www.dolibarr.org/), an enterprise resource planning and customer relationship manager. Enable using [services.dolibarr](#opt-services.dolibarr.enable).
 
+- [vosk](https://alphacephei.com/vosk/), an offline speech recognition service. Available as [services.vosk](#opt-services.vosk.enable).
+
 - [expressvpn](https://www.expressvpn.com), the CLI client for ExpressVPN. Available as [services.expressvpn](#opt-services.expressvpn.enable).
 
 - [go-autoconfig](https://github.com/L11R/go-autoconfig), IMAP/SMTP autodiscover server. Available as [services.go-autoconfig](#opt-services.go-autoconfig.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d5ab997bda38..d3b880c22aeb 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -296,6 +296,7 @@
   ./services/audio/snapserver.nix
   ./services/audio/squeezelite.nix
   ./services/audio/spotifyd.nix
+  ./services/audio/vosk.nix
   ./services/audio/ympd.nix
   ./services/backup/automysqlbackup.nix
   ./services/backup/bacula.nix
diff --git a/nixos/modules/services/audio/vosk.nix b/nixos/modules/services/audio/vosk.nix
new file mode 100644
index 000000000000..2d010761aa64
--- /dev/null
+++ b/nixos/modules/services/audio/vosk.nix
@@ -0,0 +1,89 @@
+{ config, lib, pkgs, ... }:
+let
+  cfg = config.services.vosk;
+in
+{
+  options.services.vosk = with lib; {
+    enable = mkEnableOption (lib.mdDoc "the Vosk WebSocket speech recognition server");
+    package = mkOption {
+      type = types.package;
+      default = pkgs.vosk-server;
+      defaultText = literalExpression "pkgs.vosk-server";
+      description = lib.mdDoc "The package to use for the Vosk server.";
+    };
+    interface = mkOption {
+      type = types.str;
+      default = "0.0.0.0";
+      description = lib.mdDoc "Interface the Vosk server should bind to.";
+    };
+    port = mkOption {
+      type = types.port;
+      default = 2700;
+      description = lib.mdDoc "Port the Vosk server should listen on.";
+    };
+    model = mkOption {
+      type = types.path;
+      default = pkgs.vosk.models.en-us;
+      defaultText = literalExpression "pkgs.vosk.models.en-us";
+      example = literalExpression "pkgs.vosk.models.de";
+      description = lib.mdDoc "Model the Vosk server should use.";
+    };
+    spkModel = mkOption {
+      type = types.nullOr types.path;
+      default = pkgs.vosk.models.spk;
+      defaultText = literalExpression "pkgs.vosk.models.spk";
+      description = lib.mdDoc "Speaker identification model the Vosk server should use.";
+    };
+    sampleRate = mkOption {
+      type = types.int;
+      default = 8000;
+      description = lib.mdDoc "Sample rate the Vosk server should use.";
+    };
+    maxAlternatives = mkOption {
+      type = types.int;
+      default = 0;
+      description = lib.mdDoc "The number of alternative guesses the Vosk server should return.";
+    };
+    showWords = mkOption {
+      type = types.bool;
+      default = true;
+      description = lib.mdDoc "Whether the Vosk server should return timestamps for recognised words.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.vosk = {
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      environment = {
+        HOME = "/var/empty"; # vosk-server fails if it can’t resolve HOME
+
+        VOSK_SERVER_INTERFACE = cfg.interface;
+        VOSK_SERVER_PORT = toString cfg.port;
+        VOSK_MODEL_PATH = cfg.model;
+        VOSK_SAMPLE_RATE = toString cfg.sampleRate;
+        VOSK_ALTERNATIVES = toString cfg.maxAlternatives;
+        VOSK_SHOW_WORDS = toString cfg.showWords;
+      } // (lib.optionalAttrs (!(isNull cfg.spkModel)) {
+        VOSK_SPK_MODEL_PATH = cfg.spkModel;
+      });
+      serviceConfig = {
+        ExecStart = "${cfg.package}/bin/vosk-server";
+
+        # from systemd-analyze --no-pager security vosk.service
+        CapabilityBoundingSet = null;
+        DynamicUser = true;
+        MemoryDenyWriteExecute = true;
+        PrivateDevices = true;
+        PrivateUsers = true;
+        ProtectHome = true;
+        ProtectKernelLogs = true;
+        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = "@system-service";
+      };
+    };
+  };
+}
