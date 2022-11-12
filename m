From: "Erich Spaker" <erichspaker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] terminusdb: init at 10.1.8
Date: Sat, 12 Nov 2022 18:13:57 +0000
Message-ID: <200913.patch.2d778b1b4e2e@nixpkgs.nixlore.dev>
In-Reply-To: <200913@nixpkgs.nixlore.dev>
References: <200913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200913/commits/2d778b1b4e2ef3145d439010001d818b0f1ee96d
X-GitHub-Login: blueforesticarus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/databases/terminusdb.nix | 93 +++++++++++++++++++
 nixos/tests/terminusdb.nix                    | 26 ++++++
 pkgs/servers/nosql/terminusdb/dashboard.patch | 16 ++++
 pkgs/servers/nosql/terminusdb/default.nix     | 90 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 6 files changed, 228 insertions(+)
 create mode 100644 nixos/modules/services/databases/terminusdb.nix
 create mode 100644 nixos/tests/terminusdb.nix
 create mode 100644 pkgs/servers/nosql/terminusdb/dashboard.patch
 create mode 100644 pkgs/servers/nosql/terminusdb/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ca5bf624f725..cf269443b982 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -382,6 +382,7 @@
   ./services/databases/pgmanage.nix
   ./services/databases/postgresql.nix
   ./services/databases/redis.nix
+  ./services/databases/terminusdb.nix
   ./services/databases/victoriametrics.nix
   ./services/desktops/accountsservice.nix
   ./services/desktops/bamf.nix
diff --git a/nixos/modules/services/databases/terminusdb.nix b/nixos/modules/services/databases/terminusdb.nix
new file mode 100644
index 000000000000..30c0d61d911c
--- /dev/null
+++ b/nixos/modules/services/databases/terminusdb.nix
@@ -0,0 +1,93 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  format = pkgs.formats.json { };
+  cfg = config.services.terminusdb;
+in
+{
+  options = {
+    services.terminusdb = {
+      enable = mkEnableOption (lib.mdDoc "the terminusdb server");
+
+      package = mkOption {
+        default = pkgs.terminusdb;
+        defaultText = literalExpression "pkgs.terminusdb";
+        description = lib.mdDoc "terminusdb derivation to use.";
+        type = types.package;
+      };
+
+      port = mkOption {
+        default = 6363;
+        defaultText = literalExpression "6363";
+        description = lib.mdDoc "port for terminusdb server.";
+        type = types.port;
+      };
+
+      address = mkOption {
+        default = "127.0.0.1";
+        defaultText = literalExpression "\"127.0.0.1\"";
+        description = lib.mdDoc "address for server to listen on";
+        type = types.str;
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.terminusdb = {
+      description = "Terminusdb is an open-source, document-graph database";
+      documentation = [ "https://terminusdb.com/docs" ];
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      environment = {
+        #https://terminusdb.com/docs/guides/interface-guides/cli#environment
+        TERMINUSDB_SERVER_NAME = "${cfg.address}";
+        TERMINUSDB_SERVER_PORT = "${toString cfg.port}";
+      };
+      serviceConfig = {
+        ExecStartPre = "/bin/sh -c 'test -d storage || ${cfg.package}/bin/terminusdb store init'";
+        ExecStart = "${cfg.package}/bin/terminusdb serve";
+        StateDirectory = "terminusdb";
+        WorkingDirectory = "/var/lib/terminusdb";
+        DynamicUser = "true";
+
+        #hardening
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        MemoryDenyWriteExecute = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        ProtectHostname = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        RestrictNamespaces = true;
+        NoNewPrivileges = true;
+        ProtectControlGroups = true;
+        SystemCallArchitectures = "native";
+        PrivateTmp = true;
+        LockPersonality = true;
+        ProtectSystem = true;
+        PrivateUsers = true;
+        ProtectProc = "invisible";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+        ProtectHome = true;
+        ProtectKernelLogs = true;
+        PrivateDevices = true;
+        ProtectClock = true;
+        DevicePolicy = "closed";
+        ProcSubset = "pid";
+
+        LimitNOFILE = 65536;
+        KillMode = "control-group";
+        Restart = "on-failure";
+      };
+    };
+  };
+}
diff --git a/nixos/tests/terminusdb.nix b/nixos/tests/terminusdb.nix
new file mode 100644
index 000000000000..b6bdaee90631
--- /dev/null
+++ b/nixos/tests/terminusdb.nix
@@ -0,0 +1,26 @@
+# This test runs terminusdb and checks if terminusdb is up and running
+
+import ./make-test-python.nix ({ pkgs, ...} : {
+  name = "terminusdb";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ offline ];
+  };
+
+  nodes = {
+    one = { ... }: {
+      services.terminusdb.enable = true;
+      environment.systemPackages = [ pkgs.httpie ];
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    one.wait_for_unit("terminusdb.service")
+
+    # create database
+    one.succeed(
+        "curl --fail http://localhost:6363/dashboard/"
+    )
+  '';
+})
diff --git a/pkgs/servers/nosql/terminusdb/dashboard.patch b/pkgs/servers/nosql/terminusdb/dashboard.patch
new file mode 100644
index 000000000000..72e8d4edabb5
--- /dev/null
+++ b/pkgs/servers/nosql/terminusdb/dashboard.patch
@@ -0,0 +1,16 @@
+# Should be unneeded in next release of terminus
+
+--- a/src/load_paths.pl
++++ b/src/load_paths.pl
+@@ -123,9 +123,8 @@ add_enterprise_test_path :-
+     asserta(user:file_search_path(enterprise_test, Enterprise)).
+ 
+ add_dashboard_path :-
+-    top_level_directory(Dir),
+-    directory_file_path(Dir, 'dashboard', Dashboard),
+-    directory_file_path(Dir, 'dashboard/assets', Assets),
++    getenv("TERMINUSDB_DASHBOARD_DIR", Dashboard),
++    directory_file_path(Dashboard, "assets", Assets),
+     asserta(user:file_search_path(dashboard, Dashboard)),
+     asserta(user:file_search_path(assets, Assets)).
+ 
diff --git a/pkgs/servers/nosql/terminusdb/default.nix b/pkgs/servers/nosql/terminusdb/default.nix
new file mode 100644
index 000000000000..fcbcb9431d2a
--- /dev/null
+++ b/pkgs/servers/nosql/terminusdb/default.nix
@@ -0,0 +1,90 @@
+{ stdenv, lib, makeWrapper, swiProlog, fetchFromGitHub, rustPlatform, m4, fetchzip, libjwt,cmake, pkg-config, breakpointHook }:
+
+let
+  TUS_VERSION = "0.0.10";
+  JWT_VERSION = "0.0.5";
+  DASHBOARD_VERSION = "0.0.10";
+
+  tus = fetchFromGitHub {
+    owner = "terminusdb";
+    repo = "tus";
+    rev = "v${TUS_VERSION}";
+    sha256 = "sha256-kgYDMcItdh9i3EQYOH5oxvAIUF+IoHB8tUVmCnJckS4=";
+  };
+
+  dashboard = fetchzip {
+    url = "https://github.com/terminusdb/terminusdb-dashboard/releases/download/v${DASHBOARD_VERSION}/release.tar.gz";
+    sha256 = "sha256-NyUgURa9Bg8/wMoZiVu901ERgY6PW3peGMcBAhMkVc8=";
+    stripRoot = false;
+  };
+
+  # this one is borked
+  #jwt_io = fetchFromGitHub {
+  #  owner = "terminusdb-labs";
+  #  repo = "jwt_io";
+  #  rev = "v${JWT_VERSION}";
+  #  sha256 = "sha256-d9TlellJ0wwu9zsxbCjA8tdRQqqKKHGfNV+Yqu3kaCU=";
+  #};
+
+  swiProlog_withlibs = (swiProlog.overrideAttrs (finalAttrs: previousAttrs: {
+    PKG_CONFIG_PATH = "${libjwt}/lib/pkgconfig/";
+    buildInputs = previousAttrs.buildInputs ++ [libjwt];
+  })).override {
+    extraPacks = map (dep-path: "'file://${dep-path}'") [
+      tus
+      #jwt_io
+    ];
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "terminusdb";
+  version = "10.1.8";
+
+  src = fetchFromGitHub {
+    repo = "terminusdb";
+    owner = "terminusdb";
+    rev = "v${version}";
+    sha256 = "sha256-Rga3WCaUIvGjHfgLoQ0KVBvSAACAnQNttkVlyr+ecGY=";
+  };
+
+  cargoDeps = rustPlatform.importCargoLock {
+    lockFile = "${src}/src/rust/Cargo.lock";
+  };
+  cargoRoot = "src/rust";
+
+  buildInputs = [
+    makeWrapper
+    (with rustPlatform; [
+      cargoSetupHook
+      rust.cargo
+      rust.rustc
+      rust.rustc.llvmPackages.clang
+    ])
+    m4
+    swiProlog_withlibs
+    libjwt
+    pkg-config
+  ];
+
+  patches = [ ./dashboard.patch ];
+
+  inherit dashboard;
+
+  TERMINUSDB_DASHBOARD_DIR = "${placeholder "out"}/dashboard";
+  LIBCLANG_PATH = lib.makeLibraryPath [ rustPlatform.rust.rustc.llvmPackages.libclang.lib ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp terminusdb $out/bin/
+    cp ${dashboard} -r $out/dashboard
+  '';
+  dontStrip = true;
+
+  meta = with lib; {
+    description = "A git-like open-source document graph database.";
+    homepage = "https://terminusdb.com/";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ blueforesticarus ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8fe5c03a38c8..a0adc5413f45 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24532,6 +24532,8 @@ with pkgs;
 
   tailspin = callPackage ../tools/misc/tailspin { };
 
+  terminusdb = callPackage ../servers/nosql/terminusdb { };
+
   thanos = callPackage ../servers/monitoring/thanos { };
 
   trafficserver = callPackage ../servers/http/trafficserver { };
