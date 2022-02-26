From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/opentracker: add declarative configuration
Date: Sat, 26 Feb 2022 18:13:15 +0000
Message-ID: <162013.patch.51df02287cc6@nixpkgs.nixlore.dev>
In-Reply-To: <162013@nixpkgs.nixlore.dev>
References: <162013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162013/commits/51df02287cc64fc377c8f80331e59ab379255653
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/torrent/opentracker.nix  | 249 +++++++++++++++---
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/opentracker.nix                   |  43 +++
 .../networking/p2p/opentracker/default.nix    |   1 +
 4 files changed, 257 insertions(+), 37 deletions(-)
 create mode 100644 nixos/tests/opentracker.nix

diff --git a/nixos/modules/services/torrent/opentracker.nix b/nixos/modules/services/torrent/opentracker.nix
index 892874bdad79..38e5564c91c0 100644
--- a/nixos/modules/services/torrent/opentracker.nix
+++ b/nixos/modules/services/torrent/opentracker.nix
@@ -3,57 +3,232 @@
 with lib;
 let
   cfg = config.services.opentracker;
+
+  accessListFile = attr:
+    if cfg."${attr}File" != null then
+      cfg."${attr}File"
+    else if cfg.${attr} != null then
+      pkgs.writeText
+        "opentracker-${attr}.txt"
+        (concatMapStrings (hash: "${hash}\n") cfg.${attr})
+    else
+      null;
+
+  blacklistFile = accessListFile "blacklist";
+  whitelistFile = accessListFile "whitelist";
+
+  overridenPkg = cfg.package.override {
+    blacklist = blacklistFile != null;
+    whitelist = whitelistFile != null;
+    restrictStats = cfg.restrictStats.enable;
+  };
+
+  mkService = { description, RestrictAddressFamilies, pkg, configFile }: {
+    inherit description;
+    after = [ "network.target" ];
+    requiredBy = [ "opentracker.target" ];
+    partOf = [ "opentracker.target" ];
+    unitConfig.ReloadPropagatedFrom = [ "opentracker.target" ];
+    restartIfChanged = true;
+    serviceConfig = {
+      ExecStart = "${pkg}/bin/opentracker -f ${configFile}";
+      ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+      PrivateTmp = true;
+      RuntimeDirectory = "opentracker";
+      WorkingDirectory = "/run/opentracker";
+      # By default opentracker drops all privileges and runs in chroot after starting up as root.
+
+      CapabilityBoundingSet = "CAP_SYS_CHROOT CAP_SETUID CAP_SETGID CAP_KILL";
+      ProtectSystem = "strict";
+      ProtectHome = true;
+      PrivateDevices = true;
+      ProtectKernelTunables = true;
+      ProtectKernelModules = true;
+      ProtectKernelLogs = true;
+      ProtectControlGroups = true;
+      inherit RestrictAddressFamilies;
+      RestrictNamespaces = true;
+      LockPersonality = true;
+      MemoryDenyWriteExecute = true;
+      RestrictRealtime = true;
+      RestrictSUIDSGID = true;
+      BindReadOnlyPaths = optional (blacklistFile != null) "${blacklistFile}:/run/opentracker/blacklist.txt"
+                       ++ optional (whitelistFile != null) "${whitelistFile}:/run/opentracker/whitelist.txt";
+    };
+  };
+
+  mkConfig = { name, listenAddress, statsAddresses }:
+    let
+      config = {
+        "listen.tcp_udp" = "${listenAddress}:${toString cfg.listenPort}";
+        "tracker.rootdir" = ".";
+        "access.blacklist" = if blacklistFile == null then [] else "blacklist.txt";
+        "access.whitelist" = if whitelistFile == null then [] else "whitelist.txt";
+        "access.stats" = optionals cfg.restrictStats.enable statsAddresses;
+      } // cfg.extraConfig;
+    in
+      pkgs.writeText
+        name
+        (concatStrings
+          (mapAttrsToList
+            (name: values:
+              concatMapStrings
+                (value: "${name} ${value}\n")
+                (toList values)
+            )
+            config
+          )
+        );
 in {
+  imports = [
+    (mkRemovedOptionModule [ "services" "opentracker" "extraOptions" ] ''
+      Use services.opentracker.extraConfig instead.
+      See https://erdgeist.org/gitweb/opentracker/tree/opentracker.conf.sample
+    '')
+  ];
+
   options.services.opentracker = {
     enable = mkEnableOption (lib.mdDoc "opentracker");
 
-    package = mkOption {
-      type = types.package;
-      description = lib.mdDoc ''
-        opentracker package to use
+    listenPort = mkOption {
+      type = types.port;
+      description = mdDoc ''
+        Port number to bind to.
       '';
-      default = pkgs.opentracker;
-      defaultText = literalExpression "pkgs.opentracker";
+      default = 6969;
     };
 
-    extraOptions = mkOption {
-      type = types.separatedString " ";
-      description = lib.mdDoc ''
-        Configuration Arguments for opentracker
-        See https://erdgeist.org/arts/software/opentracker/ for all params
+    listenAddress.ipv4 = mkOption {
+      type = with types; nullOr string;
+      description = mdDoc ''
+        IPv4 address to bind to. Set to null to disable IPv4 server.
       '';
-      default = "";
+      default = "0.0.0.0";
+    };
+
+    listenAddress.ipv6 = mkOption {
+      type = with types; nullOr string;
+      description = mdDoc ''
+        IPv6 address to bind to. Set to null to disable IPv6 server.
+      '';
+      default = "::";
+      example = "::1";
+    };
+
+    restrictStats = {
+      enable = mkOption {
+        type = types.bool;
+        description = mdDoc ''
+          Restrict access to tracker statistics.
+        '';
+        default = false;
+      };
+
+      allow.ipv4 = mkOption {
+        type = with types; listOf string;
+        description = mdDoc ''
+          Allow these IPv4 addresses to access stats.
+        '';
+        default = [];
+      };
+
+      allow.ipv6 = mkOption {
+        type = with types; listOf string;
+        description = mdDoc ''
+          Allow these IPv6 addresses to access stats.
+        '';
+        default = [];
+        example = [ "::1" ];
+      };
+    };
+
+    blacklist = mkOption {
+      type = with types; nullOr (listOf string);
+      description = mdDoc ''
+        Do not track torrents with these hashes.
+      '';
+      default = null;
+    };
+
+    blacklistFile = mkOption {
+      type = with types; nullOr path;
+      description = mdDoc ''
+        Do not track torrents with the hashes from this file.
+      '';
+      default = null;
+    };
+
+    whitelist = mkOption {
+      type = with types; nullOr (listOf string);
+      description = mdDoc ''
+        Only track torrents with these hashes.
+      '';
+      default = null;
+    };
+
+    whitelistFile = mkOption {
+      type = with types; nullOr path;
+      description = mdDoc ''
+        Only track torrents with the hashes from this file.
+      '';
+      default = null;
+    };
+
+    package = mkPackageOption pkgs "opentracker" {};
+
+    extraConfig = mkOption {
+      type = with types; attrsOf (oneOf [ string (listOf string) ]);
+      description = mdDoc ''
+        Configuration options for opentracker
+        See <https://erdgeist.org/gitweb/opentracker/tree/opentracker.conf.sample> for all params
+      '';
+      default = {};
+      example = {
+        "tracker.redirect_url" = "https://nixos.org/";
+      };
     };
   };
 
-  config = lib.mkIf cfg.enable {
+  config = mkIf cfg.enable {
+    assertions = [
+      { assertion = cfg.listenAddress.ipv4 != null || cfg.listenAddress.ipv6 != null;
+        message = ''
+          config.opentracker.listenAddress.ipv4 or config.opentracker.listenAddress.ipv6
+          must be non-null.
+        '';
+      }
+      { assertion = blacklistFile == null || whitelistFile == null;
+        message = "Cannot use whitelist and blacklist at the same time.";
+      }
+    ];
 
-    systemd.services.opentracker = {
+    systemd.services = (optionalAttrs (cfg.listenAddress.ipv4 != null) {
+      opentracker-v4 = mkService {
+        description = "opentracker IPv4 server";
+        RestrictAddressFamilies = "AF_INET";
+        pkg = overridenPkg.override { ipv6 = false; };
+        configFile = mkConfig {
+          name = "opentracker-v4.conf";
+          listenAddress = cfg.listenAddress.ipv4;
+          statsAddresses = cfg.restrictStats.allow.ipv4;
+        };
+      };
+    }) // (optionalAttrs (cfg.listenAddress.ipv6 != null) {
+      opentracker-v6 = mkService {
+        description = "opentracker IPv6 server";
+        RestrictAddressFamilies = "AF_INET6";
+        pkg = overridenPkg.override { ipv6 = true; };
+        configFile = mkConfig {
+          name = "opentracker-v6.conf";
+          listenAddress = "[${cfg.listenAddress.ipv6}]";
+          statsAddresses = cfg.restrictStats.allow.ipv6;
+        };
+      };
+    });
+
+    systemd.targets.opentracker = {
       description = "opentracker server";
-      after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
-      restartIfChanged = true;
-      serviceConfig = {
-        ExecStart = "${cfg.package}/bin/opentracker ${cfg.extraOptions}";
-        PrivateTmp = true;
-        WorkingDirectory = "/var/empty";
-        # By default opentracker drops all privileges and runs in chroot after starting up as root.
-
-        CapabilityBoundingSet = "CAP_SYS_CHROOT CAP_SETUID CAP_SETGID";
-        ProtectSystem = "strict";
-        ProtectHome = true;
-        PrivateDevices = true;
-        ProtectKernelTunables = true;
-        ProtectKernelModules = true;
-        ProtectKernelLogs = true;
-        ProtectControlGroups = true;
-        RestrictAddressFamilies = "AF_INET AF_INET6";
-        RestrictNamespaces = true;
-        LockPersonality = true;
-        MemoryDenyWriteExecute = true;
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-      };
     };
   };
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index aa584e95db19..0e5ea73e999f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -458,6 +458,7 @@ in {
   openstack-image-metadata = (handleTestOn ["x86_64-linux"] ./openstack-image.nix {}).metadata or {};
   openstack-image-userdata = (handleTestOn ["x86_64-linux"] ./openstack-image.nix {}).userdata or {};
   opentabletdriver = handleTest ./opentabletdriver.nix {};
+  opentracker = handleTest ./opentracker.nix {};
   owncast = handleTest ./owncast.nix {};
   image-contents = handleTest ./image-contents.nix {};
   orangefs = handleTest ./orangefs.nix {};
diff --git a/nixos/tests/opentracker.nix b/nixos/tests/opentracker.nix
new file mode 100644
index 000000000000..3517df8d4768
--- /dev/null
+++ b/nixos/tests/opentracker.nix
@@ -0,0 +1,43 @@
+import ./make-test-python.nix ({ lib, ...} : {
+  name = "opentracker";
+  meta = with lib.maintainers; {
+    maintainers = [ ];
+  };
+
+  nodes = {
+    server = { ... }: {
+      services.opentracker = {
+        enable = true;
+        whitelist = [ "e368633c136582fc3eab4a77b1c75c36151a8eef" ];
+        restrictStats.enable = true;
+        restrictStats.allow.ipv4 = [ "127.0.0.1" ];
+        extraConfig."tracker.redirect_url" = "https://nixos.org/";
+      };
+
+      networking.firewall = {
+        allowedTCPPorts = [ 6969 ];
+        allowedUDPPorts = [ 6969 ];
+      };
+    };
+
+    client = { ... }: { };
+  };
+
+  testScript = { ... }: ''
+    start_all()
+
+    server.wait_for_unit("opentracker.target")
+    server.wait_for_unit("network.target")
+    server.wait_for_open_port(6969)
+
+    assert "https://nixos.org/" in server.succeed(
+        "curl -f -s -v http://127.0.0.1:6969/ 2>&1"
+    ), "extraConfig was ignored"
+    server.succeed("curl -f -s 'http://127.0.0.1:6969/stats?mode=everything'")
+
+    client.wait_for_unit("network.target")
+
+    client.succeed("curl -f -s http://server:6969/")
+    client.fail("curl -f -s http://server:6969/stats")
+  '';
+})
diff --git a/pkgs/applications/networking/p2p/opentracker/default.nix b/pkgs/applications/networking/p2p/opentracker/default.nix
index e2b0c16c03b5..08de59f69f35 100644
--- a/pkgs/applications/networking/p2p/opentracker/default.nix
+++ b/pkgs/applications/networking/p2p/opentracker/default.nix
@@ -81,6 +81,7 @@ stdenv.mkDerivation {
 
   passthru.tests = {
     bittorrent-integration = nixosTests.bittorrent;
+    inherit (nixosTests) opentracker;
   };
 
   passthru.updateScript = ./update.sh;
