From: "sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/maloja: init
Date: Wed, 02 Mar 2022 22:22:32 +0000
Message-ID: <162546.patch.054fbeb98a3c@nixpkgs.nixlore.dev>
In-Reply-To: <162546@nixpkgs.nixlore.dev>
References: <162546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162546/commits/054fbeb98a3c5eea44f6466d8bb9c57b81c84f70
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/maloja.nix | 59 ++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/maloja.nix

diff --git a/nixos/modules/services/web-apps/maloja.nix b/nixos/modules/services/web-apps/maloja.nix
new file mode 100644
index 000000000000..8f6001e6948d
--- /dev/null
+++ b/nixos/modules/services/web-apps/maloja.nix
@@ -0,0 +1,59 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  cfg = config.services.maloja;
+  settingsFormat = pkgs.formats.ini;
+
+ in {
+
+  ###### interface
+
+  options = {
+
+    services.maloja = {
+
+      enable = mkEnableOption "maloja";
+
+      settings = mkOption {
+        name = "settings";
+        type = settingsFormat.type;
+        default = {};
+        description = ''
+          Configuration for maloja, see
+          <link xlink:href="https://github.com/krateng/maloja/blob/master/settings.md"/>
+          for supported settings.
+        '';
+      };
+
+    };
+  };
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+    services.maloja.settings = {
+      skip_setup = true;
+      timezone = mkDefault config.time.timeZone;
+      directory_state = "/var/lib/maloja";
+      directory_logs = "/var/log/maloja";
+      directory_cache = "/var/cache/maloja";
+    };
+
+    environment.etc."maloja/settings.ini".source = settingsFormat.generate "settings.ini" cfg.settings;
+
+    systemd.services.maloja = {
+      enable = true;
+      wantedBy = [ "multi-user.target" ];
+      environment.MALOJA_DIRECTORY_CONFIG = "/etc/maloja";
+      serviceConfig = {
+        DynamicUser = true;
+        DataDirectory = "maloja";
+        StateDirectory = "maloja";
+        LogsDirectory = "maloja";
+        CacheDirectory = "maloja";
+        ExecStart = "${pkgs.maloja}/bin/maloja run";
+      };
+    };
+  };
+}
