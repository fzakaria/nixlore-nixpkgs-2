From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/url-bot-rs: init
Date: Sun, 29 Nov 2020 03:52:43 +0000
Message-ID: <105315.patch.dcb12dc314a2@nixpkgs.nixlore.dev>
In-Reply-To: <105315@nixpkgs.nixlore.dev>
References: <105315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105315/commits/dcb12dc314a23a4e2f0b36c54416cb0dfddbc3a0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

url-bot-rs is a minimal IRC bot that looks up URLs posted on IRC and
extracts title and other metadata and relays it back to the IRC channel
it was originally mentioned.
---
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/url-bot-rs.nix        | 135 ++++++++++++++++++
 2 files changed, 136 insertions(+)
 create mode 100644 nixos/modules/services/networking/url-bot-rs.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c2b1e8866863..ad530f6248f7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -910,6 +910,7 @@
   ./services/networking/unifi.nix
   ./services/video/unifi-video.nix
   ./services/video/rtsp-simple-server.nix
+  ./services/networking/url-bot-rs.nix
   ./services/networking/v2ray.nix
   ./services/networking/vsftpd.nix
   ./services/networking/wasabibackend.nix
diff --git a/nixos/modules/services/networking/url-bot-rs.nix b/nixos/modules/services/networking/url-bot-rs.nix
new file mode 100644
index 000000000000..22c47cc8f0d6
--- /dev/null
+++ b/nixos/modules/services/networking/url-bot-rs.nix
@@ -0,0 +1,135 @@
+{ lib, config, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.url-bot-rs;
+
+  format = pkgs.formats.toml {};
+  configFile = format.generate "url-bot-rs.toml" cfg.settings;
+in
+{
+  options.services.url-bot-rs = {
+    enable = mkEnableOption "Minimal IRC URL bot in Rust";
+
+    extraArgs = mkOption {
+      type = types.listOf types.str;
+      default = [];
+      example = [ "--verbose" ];
+      description = ''
+        List of additional command line parameters for url-bot-rs.
+      '';
+    };
+
+    settings = mkOption {
+      type = format.type;
+      default = {};
+      description = ''
+        Configuration for url-bot-rs, see <link xlink:href="https://github.com/nuxeh/url-bot-rs#configuration-file-options"/>
+        for supported values.
+      '';
+    };
+
+    nickname = mkOption {
+      type = types.str;
+      default = "url-bot-rs";
+      example = "urlify";
+      description = ''
+        Primary nickname of the bot on IRC.
+      '';
+    };
+
+    server = mkOption {
+      type = types.str;
+      example = "irc.example.com";
+      description = ''
+        Hostname of the IRC server to connect to.
+      '';
+    };
+
+    port = mkOption {
+      type = types.port;
+      default = 6667;
+      example = 6697;
+      description = ''
+        Port of the IRC server to connect to.
+      '';
+    };
+
+    ssl = mkOption {
+      type = types.bool;
+      default = cfg.port == 6697;
+      description = ''
+        Whether to enable SSL/TLS on the IRC connection.
+      '';
+    };
+
+    channels = mkOption {
+      type = types.listOf types.str;
+      default = [];
+      example = ["#nixos"];
+      description = ''
+        List of channels the bot joins on connect.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.url-bot-rs.settings = {
+      connection = mapAttrs (name: mkDefault) {
+        # These are the basic settings required to get the bot connected and joined.
+        nickname = cfg.nickname;
+        server = cfg.server;
+        port = cfg.port;
+        use_ssl = cfg.ssl;
+        channels = cfg.channels;
+      };
+    };
+
+    systemd.services.url-bot-rs = {
+      description = "Minimal IRC URL bot in Rust";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      environment.HOME = "/var/lib/url-bot-rs";
+
+      serviceConfig = {
+        ExecStart = "${pkgs.url-bot-rs}/bin/url-bot-rs -c ${configFile} " + concatStringsSep " " cfg.extraArgs;
+        DynamicUser = true;
+        Restart = "always";
+        RestartSec = 10;
+
+        AmbientCapabilities = "";
+        CapabilityBoundingSet = "";
+        DeviceAllow = [
+          "/dev/stdin"
+          "/dev/stdout"
+          "/dev/stderr"
+        ];
+        DevicePolicy = "strict";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        PrivateDevices = true;
+        PrivateNetwork = false;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
+        StateDirectory = "url-bot-rs";
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [ "@system-service" ];
+        UMask = "0177";
+
+      };
+    };
+  };
+
+  meta.buildDocsInSandbox = false;
+}
