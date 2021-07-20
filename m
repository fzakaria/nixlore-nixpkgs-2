From: "Pacman99" <pachum99@myrdd.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/etesync-web: init module and test
Date: Tue, 20 Jul 2021 00:38:30 +0000
Message-ID: <130680.patch.e35a4a2f1084@nixpkgs.nixlore.dev>
In-Reply-To: <130680@nixpkgs.nixlore.dev>
References: <130680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130680/commits/e35a4a2f108457600811515fba2abea3078de175
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/web-apps/etesync-web.nix | 50 +++++++++++++++++++
 nixos/tests/etesync-web.nix                   | 17 +++++++
 3 files changed, 68 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/etesync-web.nix
 create mode 100644 nixos/tests/etesync-web.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9aa8817ca517..13cb4fed408f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1030,6 +1030,7 @@
   ./services/web-apps/engelsystem.nix
   ./services/web-apps/ethercalc.nix
   ./services/web-apps/fluidd.nix
+  ./services/web-apps/etesync-web.nix
   ./services/web-apps/galene.nix
   ./services/web-apps/gerrit.nix
   ./services/web-apps/gotify-server.nix
diff --git a/nixos/modules/services/web-apps/etesync-web.nix b/nixos/modules/services/web-apps/etesync-web.nix
new file mode 100644
index 000000000000..8584f9a8c57e
--- /dev/null
+++ b/nixos/modules/services/web-apps/etesync-web.nix
@@ -0,0 +1,50 @@
+{ lib, config, pkgs, ... }:
+with lib;
+let
+  cfg = config.services.etesync-web;
+  etebaseHost = config.services.etebase-server.settings.allowed_hosts.allowed_host1;
+  pkg = pkgs.etesync-web.override { inherit (cfg) defaultServer; };
+  webRoot = "${pkg}/libexec/${pkg.pname}/deps/${pkg.pname}/build/";
+in
+{
+  meta.maintainers = with maintainers; [ pacman99 ];
+  options = {
+    services.etesync-web = {
+      enable = mkEnableOption "host etesync web interface with nginx";
+      hostName = mkOption {
+        type = types.str;
+        description = ''
+          The hostName to serve etesync-web from
+        '';
+      };
+      defaultServer = mkOption {
+        type = with types; nullOr str;
+        default = if etebaseHost != "0.0.0.0" then etebaseHost else null;
+        defaultText = ''
+          if set ''${config.services.etebase-server.settings.allowed_hosts.allowed_host1}, otherwise https://etebase.com"
+        '';
+        description = ''
+          The default etebase server to login to
+        '';
+      };
+    };
+  };
+  config = lib.mkIf cfg.enable {
+    services.nginx = {
+      enable = true;
+      virtualHosts.${cfg.hostName} = {
+        locations."/" = {
+          root = webRoot;
+          tryFiles = "\$uri \$uri/ /index.html =404";
+          extraConfig = ''
+            autoindex on;
+          '';
+        };
+        locations."= /50x.html".root = webRoot;
+        extraConfig = ''
+          error_page   500 502 503 504  /50x.html;
+        '';
+      };
+    };
+  };
+}
diff --git a/nixos/tests/etesync-web.nix b/nixos/tests/etesync-web.nix
new file mode 100644
index 000000000000..88c9e12e644d
--- /dev/null
+++ b/nixos/tests/etesync-web.nix
@@ -0,0 +1,17 @@
+import ./make-test-python.nix ({ pkgs, ... }: {
+  name = "etesync-web";
+  meta = with pkgs.lib; {
+    maintainers = with maintainers; [ pacman99 ];
+  };
+  machine = { ... }: {
+    services.etesync-web = {
+      enable = true;
+      hostName = "localhost";
+    };
+  };
+  testScript = ''
+    machine.wait_for_unit("nginx.service")
+    machine.wait_for_unit("multi-user.target")
+    assert "EteSync - Secure Data Sync" in machine.succeed("curl http://localhost")
+  '';
+})
