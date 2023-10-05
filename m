From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/veyon: init module
Date: Thu, 05 Oct 2023 18:29:49 +0000
Message-ID: <259236.patch.1958935912e8@nixpkgs.nixlore.dev>
In-Reply-To: <259236@nixpkgs.nixlore.dev>
References: <259236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259236/commits/1958935912e82cc123b92554de6f6f3306da671a
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |  1 +
 nixos/modules/services/networking/veyon.nix | 27 +++++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 nixos/modules/services/networking/veyon.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 03cfc4033540..56726e251ef0 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1504,6 +1504,7 @@
   ./services/networking/v2raya.nix
   ./services/networking/vdirsyncer.nix
   ./services/networking/veilid.nix
+  ./services/networking/veyon.nix
   ./services/networking/vsftpd.nix
   ./services/networking/vwifi.nix
   ./services/networking/wasabibackend.nix
diff --git a/nixos/modules/services/networking/veyon.nix b/nixos/modules/services/networking/veyon.nix
new file mode 100644
index 000000000000..2608e2a0abd5
--- /dev/null
+++ b/nixos/modules/services/networking/veyon.nix
@@ -0,0 +1,27 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.veyon;
+in
+{
+  options = {
+    services.veyon = {
+      enable = lib.mkEnableOption "Veyon";
+      package = lib.mkPackageOption pkgs "veyon" { };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.dbus.enable = true;
+    environment.systemPackages = [ cfg.package ];
+    systemd.packages = [ cfg.package ];
+    systemd.services.veyon.wantedBy = [ "multi-user.target" ];
+  };
+
+  meta.maintainers = pkgs.veyon.meta.maintainers;
+}
