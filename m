From: "davidak" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/speechd: init module
Date: Sat, 18 Jul 2020 12:53:29 +0000
Message-ID: <93416.patch.676328832483@nixpkgs.nixlore.dev>
In-Reply-To: <93416@nixpkgs.nixlore.dev>
References: <93416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93416/commits/67632883248309f4c600dd4b4c4478e63ef1df62
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix            |  1 +
 nixos/modules/services/audio/speechd.nix | 40 ++++++++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 nixos/modules/services/audio/speechd.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f361163ca631..38c5b28b0022 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -219,6 +219,7 @@
   ./services/audio/slimserver.nix
   ./services/audio/snapserver.nix
   ./services/audio/squeezelite.nix
+  ./services/audio/speechd.nix
   ./services/audio/spotifyd.nix
   ./services/audio/ympd.nix
   ./services/backup/automysqlbackup.nix
diff --git a/nixos/modules/services/audio/speechd.nix b/nixos/modules/services/audio/speechd.nix
new file mode 100644
index 000000000000..20b572eadef1
--- /dev/null
+++ b/nixos/modules/services/audio/speechd.nix
@@ -0,0 +1,40 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.speechd;
+#  configDir = pkgs.writeTextDir "pdns.conf" "${cfg.extraConfig}";
+in {
+  options = {
+    services.speechd = {
+      enable = mkEnableOption "Speech-Dispatcher";
+
+#      extraConfig = mkOption {
+#        type = types.lines;
+#        default = "launch=bind";
+#        description = ''
+#          Extra lines to be added verbatim to the config file.
+#        '';
+#      };
+
+    };
+  };
+
+  config = mkIf config.services.speechd.enable {
+    systemd = {
+      packages = [ pkgs.speechd ];
+
+#      services.pdns = {
+#        wantedBy = [ "multi-user.target" ];
+#        serviceConfig = {
+#          ExecStart = [
+ #           ""
+#            "${pkgs.powerdns}/bin/pdns_server --guardian=no --daemon=no --disable-syslog --log-timestamp=no --write-pid=no --config-dir=${configDir}"
+#          ];
+#        };
+        
+      };
+    };
+  };
+}
\ No newline at end of file
