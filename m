From: "Kritnich" <kritnich@kritni.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/pz-server: add module for Project Zomboid dedicated server
Date: Sat, 01 Jan 2022 02:53:50 +0000
Message-ID: <153023.patch.6daa73b55980@nixpkgs.nixlore.dev>
In-Reply-To: <153023@nixpkgs.nixlore.dev>
References: <153023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153023/commits/6daa73b559803213d5551a422e81162e11dcb4fa
X-GitHub-Login: Kritnich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                 |   1 +
 nixos/modules/module-list.nix              |   1 +
 nixos/modules/services/games/pz-server.nix | 108 +++++++++++++++++++++
 3 files changed, 110 insertions(+)
 create mode 100644 nixos/modules/services/games/pz-server.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 9d620084308b..9c2d3997fd2e 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -662,6 +662,7 @@ in
       webdav = 322;
       pipewire = 323;
       rstudio-server = 324;
+      pzserver = 325;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fdf93f2e17c5..67d20de2ea2a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -408,6 +408,7 @@
   ./services/games/minecraft-server.nix
   ./services/games/minetest-server.nix
   ./services/games/openarena.nix
+  ./services/games/pz-server.nix
   ./services/games/quake3-server.nix
   ./services/games/teeworlds.nix
   ./services/games/terraria.nix
diff --git a/nixos/modules/services/games/pz-server.nix b/nixos/modules/services/games/pz-server.nix
new file mode 100644
index 000000000000..f58f0856396e
--- /dev/null
+++ b/nixos/modules/services/games/pz-server.nix
@@ -0,0 +1,108 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.pz-server;
+in {
+
+  options.services.pz-server = {
+
+    enable = mkEnableOption "Project Zomboid server";
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.pz-server;
+      example = literalExpression "pkgs.pz-server";
+      description = ''
+        Project Zomboid server package to use.
+      '';
+    };
+
+    stateDir = mkOption {
+      type = types.path;
+      default = "/var/lib/Zomboid";
+      description = ''
+        Server state directory.
+      '';
+    };
+
+    adminPasswordFile = mkOption {
+      type = types.path;
+      default = null;
+      example = literalExpression "/var/secrets/pzserver_pw";
+      description = ''
+        Path to admin password in a file.
+      '';
+    };
+
+    openFirewall = mkEnableOption "opening the firewall ports for Project Zomboid";
+
+    jvmOpts = mkOption {
+      type = types.listOf types.str;
+      default = [
+        "-Xms2g"
+        "-Xmx2g"
+      ];
+      description = ''
+        Populate the JAVA_TOOL_OPTIONS environment variable.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    systemd.services.pz-server = {
+      description = "Project Zomboid server";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        Sockets = [ "pz-server.socket" ];
+        StandardInput = "socket";
+        StandardOutput = "journal";
+        StandardError = "journal";
+        ExecStart = "${cfg.package}/bin/pz-server -cachedir=${cfg.stateDir} -adminpassword $(cat ${cfg.adminPasswordFile})";
+        ExecStop = pkgs.writeShellScript "pz-server-stop.sh" ''
+          echo "quit" > /run/pzserver.stdin
+          while kill -0 $MAINPID 2>/dev/null; do sleep 1; done
+        '';
+        User = "pzserver";
+        Restart = "always";
+        WorkingDirectory = cfg.stateDir;
+      };
+
+      environment = {
+        JAVA_TOOL_OPTIONS = builtins.concatStringsSep " " cfg.jvmOpts;
+      };
+    };
+
+    systemd.sockets.pz-server = {
+      wantedBy = [ "sockets.target" ];
+      socketConfig = {
+        Service = [ "pz-server.service" ];
+        ListenFIFO = "/run/pzserver.stdin";
+        SocketGroup = "pzserver";
+        SocketMode = "660";
+        RemoveOnStop = true;
+      };
+    };
+
+    users.users.pzserver = {
+      isSystemUser = true;
+      group = "pzserver";
+      home = cfg.stateDir;
+      createHome = true;
+      description = "Project Zomboid server user";
+    };
+    users.groups.pzserver = {};
+
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedUDPPorts = [ 8766 16261 ];
+    };
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ kritnich ];
+  };
+}
