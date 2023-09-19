From: "francescoDeSimone" <francesco.desimone@canonical.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] olivetin: init at 2023.03.25
Date: Tue, 19 Sep 2023 07:01:59 +0000
Message-ID: <256045.patch.50ecedaf8128@nixpkgs.nixlore.dev>
In-Reply-To: <256045@nixpkgs.nixlore.dev>
References: <256045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256045/commits/50ecedaf8128c7a04d5a39caf7036553d588cf9d
X-GitHub-Login: FrancescoDeSimone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/admin/olivetin.nix | 62 +++++++++++++++++++++++
 pkgs/tools/admin/olivetin/default.nix     | 23 +++++++++
 2 files changed, 85 insertions(+)
 create mode 100644 nixos/modules/services/admin/olivetin.nix
 create mode 100644 pkgs/tools/admin/olivetin/default.nix

diff --git a/nixos/modules/services/admin/olivetin.nix b/nixos/modules/services/admin/olivetin.nix
new file mode 100644
index 000000000000..c680b548187f
--- /dev/null
+++ b/nixos/modules/services/admin/olivetin.nix
@@ -0,0 +1,62 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  cfg = config.services.olivetin;
+in
+{
+  options = {
+    services.olivetin = {
+      enable = mkEnableOption (lib.mdDoc "OliveTin");
+
+      dataDir = mkOption {
+        type = types.str;
+        default = "/var/lib/olivetin/";
+        description = lib.mdDoc "The directory where Olivetin stores its data files.";
+      };
+
+      openFirewall = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Open ports in the firewall for the OliveTin web interface
+        '';
+      };
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.olivetin;
+        defaultText = literalExpression "pkgs.olivetin";
+        description = lib.mdDoc ''
+          OliveTin package to use.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.tmpfiles.rules = [
+      "d '${cfg.dataDir}' 0700 ${cfg.user} ${cfg.group} - -"
+    ];
+
+    systemd.services.olivetin = {
+      description = "OliveTin";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        ExecStart = "${cfg.package}/bin/OliveTin -configdir='${cfg.dataDir}'";
+        Restart = "on-failure";
+      };
+    };
+
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = [ 1340 ];
+    };
+  };
+}
+
diff --git a/pkgs/tools/admin/olivetin/default.nix b/pkgs/tools/admin/olivetin/default.nix
new file mode 100644
index 000000000000..3ace63fb5cfc
--- /dev/null
+++ b/pkgs/tools/admin/olivetin/default.nix
@@ -0,0 +1,23 @@
+{ lib, stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "olivetin";
+  version = "2023.03.25";
+  os = "linux";
+  arch = "amd64";
+
+  src = fetchurl {
+    url = "https://github.com/OliveTin/OliveTin/releases/download/${version}/OliveTin-${os}-${arch}.tar.gz";
+    hash = "sha256-s+6Em0r03dicTO4BrgfuaJYog2+USJlvFOGnAw9bD3E=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp OliveTin $out/bin/
+  '';
+  meta = {
+    description = "OliveTin gives safe and simple access to predefined shell commands from a web interface.";
+    homepage = "https://www.olivetin.app/";
+    license = lib.licenses.agpl3Only;
+  };
+}
