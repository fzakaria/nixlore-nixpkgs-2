From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/systemd-lock-handler: add module
Date: Tue, 25 Apr 2023 02:48:48 +0000
Message-ID: <228063.patch.a4b6d58b19c0@nixpkgs.nixlore.dev>
In-Reply-To: <228063@nixpkgs.nixlore.dev>
References: <228063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228063/commits/a4b6d58b19c042544766b4777e121474e3f9c0eb
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../system/systemd-lock-handler/default.nix   | 33 +++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 nixos/modules/services/system/systemd-lock-handler/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index bbbe8682fd07..dd63b4b27683 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1120,6 +1120,7 @@
   ./services/system/saslauthd.nix
   ./services/system/self-deploy.nix
   ./services/system/systembus-notify.nix
+  ./services/system/systemd-lock-handler
   ./services/system/uptimed.nix
   ./services/torrent/deluge.nix
   ./services/torrent/flexget.nix
diff --git a/nixos/modules/services/system/systemd-lock-handler/default.nix b/nixos/modules/services/system/systemd-lock-handler/default.nix
new file mode 100644
index 000000000000..b8381b53a986
--- /dev/null
+++ b/nixos/modules/services/system/systemd-lock-handler/default.nix
@@ -0,0 +1,33 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+with lib; let
+  cfg = config.services.systemd-lock-handler;
+in {
+  options.services.systemd-lock-handler = {
+    enable = mkEnableOption (lib.mdDoc "systemd-lock-handler");
+    package = mkOption {
+      default = pkgs.systemd-lock-handler;
+      defaultText = literalExpression "pkgs.systemd-lock-handler";
+      type = types.package;
+      description = lib.mdDoc "systemd-lock-handler package to use.";
+    };
+    config = mkIf cfg.enable {
+      systemd.user.services.systemd-lock-handler = {
+        description = "Logind lock event to systemd target translation";
+        wantedBy = [ "default.target" ];
+        serviceConfig = {
+          Documentation = "https://sr.ht/~whynothugo/systemd-lock-handler";
+          Slice = [ "session.slice" ];
+          ExecStart = "${cfg.package}/bin/systemd-lock-handler";
+          Type = "notify";
+          Restart = "on-failure";
+          RestartSec = "10s";
+        };
+      };
+    };
+  };
+}
