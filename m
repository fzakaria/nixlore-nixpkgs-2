From: =?utf-8?q?PedroHLC_=E2=98=AD?= <root@pedrohlc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rqlite: init at 7.5.0
Date: Fri, 27 May 2022 16:22:13 +0000
Message-ID: <174965.patch.f69dd548281f@nixpkgs.nixlore.dev>
In-Reply-To: <174965@nixpkgs.nixlore.dev>
References: <174965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174965/commits/f69dd548281f56b89d258bd41bbe590f2fcb3158
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |   1 +
 nixos/modules/services/databases/rqlite.nix | 119 ++++++++++++++++++++
 pkgs/servers/sql/rqlite/default.nix         |  49 ++++++++
 pkgs/top-level/all-packages.nix             |   2 +
 4 files changed, 171 insertions(+)
 create mode 100644 nixos/modules/services/databases/rqlite.nix
 create mode 100644 pkgs/servers/sql/rqlite/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f7357036d69d..052934caa564 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -362,6 +362,7 @@
   ./services/databases/postgresql.nix
   ./services/databases/redis.nix
   ./services/databases/riak.nix
+  ./services/databases/rqlite.nix
   ./services/databases/victoriametrics.nix
   ./services/desktops/accountsservice.nix
   ./services/desktops/bamf.nix
diff --git a/nixos/modules/services/databases/rqlite.nix b/nixos/modules/services/databases/rqlite.nix
new file mode 100644
index 000000000000..807cae7321d0
--- /dev/null
+++ b/nixos/modules/services/databases/rqlite.nix
@@ -0,0 +1,119 @@
+{ config, lib, pkgs, ... }:
+with lib;
+let
+  cfg = config.services.rqlite;
+
+  rqlite = cfg.package;
+
+  runDir = "/run/rqlite";
+in
+{
+  options = {
+    services.rqlite = {
+      enable = mkEnableOption "The Rqlite server";
+
+      package = mkOption {
+        default = pkgs.rqlite;
+        defaultText = literalExpression "pkgs.rqlite";
+        type = types.package;
+        example = literalExpression "pkgs.rqlite";
+        description = ''
+          Which Rqlite package to be installed: <code>pkgs.rqlite</code>
+        '';
+      };
+
+      httpPort = mkOption {
+        default = 4001;
+        type = types.port;
+        description = ''
+          HTTP port Rqlite uses.
+        '';
+      };
+
+      raftPort = mkOption {
+        default = 4002;
+        type = types.port;
+        description = ''
+          Raft port Rqlite uses.
+        '';
+      };
+
+      user = mkOption {
+        default = "rqlite";
+        type = types.str;
+        description = ''
+          User account under which rqlite runs.
+        '';
+      };
+
+      group = mkOption {
+        default = "rqlite";
+        type = types.str;
+        description = ''
+          Group account under which rqlite runs.
+        '';
+      };
+
+      stateDirectory = mkOption {
+        default = "rqlite";
+        type = types.str;
+        description = ''
+          SystemD's State Directories containing the databases
+        '';
+      };
+
+      # TODO: In the future we could add "services.rqlite.clusters.<id>.join".
+    };
+  };
+
+  config = mkIf config.services.rqlite.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.tmpfiles.rules = [
+      "d '${runDir}' 0770 ${cfg.user} ${cfg.group}"
+    ];
+    systemd.services.rqlite =
+      {
+        description = "Rqlite server";
+
+        wantedBy = [ "multi-user.target" ];
+
+        after = [ "network-online.target" ];
+        wants = [ "network-online.target" ];
+
+        serviceConfig = {
+          User = cfg.user;
+          Group = cfg.group;
+          LogsDirectory = "rqlite";
+          LogsDirectoryMode = "0770";
+          ExecStart = "${rqlite}/bin/rqlited -http-addr 0.0.0.0:${cfg.httpPort} -raft-addr 0.0.0.0:${cfg.raftPort} $STATE_DIRECTOR";
+          Restart = always;
+          # Security
+          NoNewPrivileges = true;
+          ProtectSystem = strict;
+          ProtectHome = yes;
+          StateDirectory = rqlite;
+          StateDirectoryMode = 0770;
+          ConfigurationDirectory = rqlite;
+          ConfigurationDirectoryMode = 0770;
+          PrivateTmp = true;
+          ProtectKernelTunables = true;
+          ProtectKernelModules = true;
+          ProtectKernelLogs = true;
+          ProtectControlGroups = true;
+        };
+      };
+
+    users.users = optionalAttrs (cfg.user == "rqlite") {
+      rqlite = {
+        description = "Rqlite server user";
+        group = cfg.group;
+        uid = config.ids.uids.rqlite;
+      };
+    };
+
+    users.groups = optionalAttrs (cfg.group == "rqlite") {
+      rqlite.gid = config.ids.gids.rqlite;
+    };
+  };
+}
diff --git a/pkgs/servers/sql/rqlite/default.nix b/pkgs/servers/sql/rqlite/default.nix
new file mode 100644
index 000000000000..fcb9ac2a3bb9
--- /dev/null
+++ b/pkgs/servers/sql/rqlite/default.nix
@@ -0,0 +1,49 @@
+{ fetchFromGitHub, lib, buildGoModule }:
+
+buildGoModule rec {
+  pname = "rqlite";
+  version = "7.5.0";
+
+  src = fetchFromGitHub {
+    owner = "rqlite";
+    repo = "rqlite";
+    rev = "v${version}";
+    sha256 = "sha256-qdRSX5QNABuMyBEkYAs16kW26gfl+M7oVygawRGeJUI=";
+  };
+
+  vendorSha256 = "sha256-YT1nK1vFmNCRJyWOiQhSJr83qW8uxkHXCZ81/Ch6qpg=";
+
+  modRoot = ".";
+  subPackages = [
+    # I didn't remove any of the originals ones, it's here to save us time...
+    "auth"
+    "aws"
+    "cluster"
+    "cmd"
+    "cmd/rqbench"
+    "cmd/rqlite"
+    "cmd/rqlite/http"
+    "cmd/rqlited"
+    "command"
+    "command/encoding"
+    "db"
+    "disco"
+    "http"
+    "log"
+    "queue"
+    "store"
+    "system_test"
+    "tcp"
+    "tcp/pool"
+  ];
+
+  doCheck = false; # Not passing "system_test" that uses the internet.
+
+  meta = with lib; {
+    description = "The lightweight, distributed relational database built on SQLite";
+    homepage = "https://github.com/rqlite/rqlite";
+    license = licenses.mit;
+    maintainers = with maintainers; [ pedrohlc ];
+    platforms = platforms.unix; # it works in homebrew, so I imagine it works in darwin.
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d16d3298d1f..28b59f67d8b7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20411,6 +20411,8 @@ with pkgs;
 
   rover = callPackage ../development/tools/rover { };
 
+  rqlite = callPackage ../servers/sql/rqlite { };
+
   rshell = python3.pkgs.callPackage ../development/embedded/rshell { };
 
   rttr = callPackage ../development/libraries/rttr { };
