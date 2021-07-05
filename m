From: "Alex Zero" <joseph@marsden.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tayga: init
Date: Mon, 05 Jul 2021 23:13:27 +0000
Message-ID: <129390.patch.e5be7fdeb9d3@nixpkgs.nixlore.dev>
In-Reply-To: <129390@nixpkgs.nixlore.dev>
References: <129390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129390/commits/e5be7fdeb9d39550c96029b24db86111983f9e95
X-GitHub-Login: RealityAnomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |   1 +
 nixos/modules/services/networking/tayga.nix | 122 ++++++++++++++++++++
 2 files changed, 123 insertions(+)
 create mode 100644 nixos/modules/services/networking/tayga.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 980e7027c98c..385845e3b9b0 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -832,6 +832,7 @@
   ./services/networking/syncthing-relay.nix
   ./services/networking/syncplay.nix
   ./services/networking/tailscale.nix
+  ./services/networking/tayga.nix
   ./services/networking/tcpcrypt.nix
   ./services/networking/teamspeak3.nix
   ./services/networking/tedicross.nix
diff --git a/nixos/modules/services/networking/tayga.nix b/nixos/modules/services/networking/tayga.nix
new file mode 100644
index 000000000000..e36006417484
--- /dev/null
+++ b/nixos/modules/services/networking/tayga.nix
@@ -0,0 +1,122 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  cfg = config.services.networking.tayga;
+
+  # Converts an address set to a string
+  strAddr = addr: "${addr.address}/${toString addr.prefixLength}";
+
+  configFile = pkgs.writeText "tayga.conf" ''
+    tun-device nat64
+
+    ipv4-addr ${cfg.ipv4.address}
+    ${optionalString (cfg.ipv6.address != null) "ipv6-addr ${cfg.ipv6.address}"}
+
+    prefix ${strAddr cfg.ipv6.pool}
+    dynamic-pool ${strAddr cfg.ipv4.pool}
+    data-dir ${cfg.dataDir}
+  '';
+
+  makeRouteCommands = oper: ''
+    ip addr ${oper} ${cfg.ipv4.router.address} dev nat64
+    ip addr ${oper} ${cfg.ipv6.router.address} dev nat64
+  '';
+
+  addrOpts = v:
+    assert v == 4 || v == 6;
+    {
+      options = {
+        address = mkOption {
+          type = types.str;
+          description = "IPv${toString v} address.";
+        };
+
+        prefixLength = mkOption {
+          type = types.addCheck types.int (n: n >= 0 && n <= (if v == 4 then 32 else 128));
+          description = ''
+            Subnet mask of the interface, specified as the number of
+            bits in the prefix (<literal>${if v == 4 then "24" else "64"}</literal>).
+          '';
+        };
+      };
+    };
+
+  versionOpts = v: {
+    options = {
+      router = {
+        address = mkOption {
+          type = types.str;
+          description = "The IPv${toString v} address of the router.";
+        };
+      };
+
+      address = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = "The source IPv${toString v} address for the Tayga server.";
+      };
+
+      pool = mkOption {
+        type = with types; nullOr (submodule (addrOpts v));
+        description = "The pool of IPv${toString v} addresses to use for translation.";
+      };
+    };
+  };
+in
+{
+  options = {
+    services.networking.tayga = {
+      enable = mkEnableOption "Tayga";
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.tayga;
+        defaultText = "pkgs.tayga";
+        description = "This option specifies the tayga package to use.";
+      };
+
+      ipv4 = mkOption {
+        type = types.submodule (versionOpts 4);
+        description = "IPv4-specific configuration.";
+      };
+
+      ipv6 = mkOption {
+        type = types.submodule (versionOpts 6);
+        description = "IPv6-specific configuration.";
+      };
+
+      dataDir = mkOption {
+        type = types.path;
+        default = "/var/lib/tayga";
+        description = "Directory for persistent data";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.tayga = {
+      description = "Stateless NAT64 implementation";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      path = [ pkgs.iproute ];
+
+      postStart = ''
+        ip link set nat64 up
+        ${makeRouteCommands "add"}
+      '';
+
+      preStop = ''
+        ${makeRouteCommands "del"}
+        ip link set nat64 down
+      '';
+
+      serviceConfig = {
+        ExecStart = "${cfg.package}/bin/tayga -n -c ${configFile}";
+        ExecReload = "${pkgs.coreutils}/bin/kill -SIGHUP $MAINPID";
+        Restart = "always";
+      };
+    };
+  };
+}
