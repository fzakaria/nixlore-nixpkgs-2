From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos: add NNCP module
Date: Sun, 14 Nov 2021 20:00:06 +0000
Message-ID: <146011.patch.8d45e389e1da@nixpkgs.nixlore.dev>
In-Reply-To: <146011@nixpkgs.nixlore.dev>
References: <146011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146011/commits/8d45e389e1daf9feb2098a0d213350d9b4ece3ec
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a module that generates a global NNCP configuration and adds a
TCP synchronization service.
---
 nixos/modules/module-list.nix              |   1 +
 nixos/modules/services/networking/nncp.nix | 151 +++++++++++++++++++++
 nixos/tests/nncp.nix                       |  75 ++++++++++
 pkgs/tools/misc/nncp/default.nix           |   3 +
 4 files changed, 230 insertions(+)
 create mode 100644 nixos/modules/services/networking/nncp.nix
 create mode 100644 nixos/tests/nncp.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 49509171c3f6..ca9ab292f30d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -807,6 +807,7 @@
   ./services/networking/nix-serve.nix
   ./services/networking/nix-store-gcs-proxy.nix
   ./services/networking/nixops-dns.nix
+  ./services/networking/nncp.nix
   ./services/networking/nntp-proxy.nix
   ./services/networking/nsd.nix
   ./services/networking/ntopng.nix
diff --git a/nixos/modules/services/networking/nncp.nix b/nixos/modules/services/networking/nncp.nix
new file mode 100644
index 000000000000..8898ddabb92d
--- /dev/null
+++ b/nixos/modules/services/networking/nncp.nix
@@ -0,0 +1,151 @@
+{ config, lib, pkgs, ... }:
+with lib;
+
+let
+  statefulCfgFile = "/etc/nncp.secrets";
+  nixosCfgFile = "/run/nncp.hjson";
+  programCfg = config.programs.nncp;
+  daemonCfg = config.services.nncp.daemon;
+  settingsFormat = pkgs.formats.json { };
+  jsonCfgFile = settingsFormat.generate "nncp.json" programCfg.settings;
+in {
+  options = {
+    programs.nncp = {
+
+      enable = mkEnableOption "NNCP (Node to Node copy) utilities";
+
+      group = mkOption {
+        type = types.str;
+        default = "nncp";
+        description = ''
+          UNIX group that users must be in to use <literal>nncp</literal>.
+        '';
+      };
+
+      settings = mkOption {
+        type = settingsFormat.type;
+        description = ''
+          NNCP configuration, see
+          <link xlink:href="http://www.nncpgo.org/Configuration.html"/>.
+          At runtime these settings will overlay the contents of the file
+          <literal>${statefulCfgFile}</literal> and will be symlinked at
+          <literal>/etc/nncp.hjson</literal>. If <literal>${statefulCfgFile}</literal>
+          does not exist then it will be generated.
+          Node keypairs go in <literal>${statefulCfgFile}</literal>, do
+          not specify them in <literal>settings</literal> as they will be leaked
+          into <literal>/nix/store</literal>!
+        '';
+        default = { };
+      };
+
+    };
+
+    services.nncp = {
+
+      daemon = {
+        enable = mkEnableOption ''
+          NNCP TCP synronization daemon.
+          The daemon will take configuration from
+          <xref linkend="opt-programs.nncp.settings"/>
+        '';
+        listenStreams = mkOption {
+          type = with types; listOf str;
+          description = ''
+            TCP sockets to bind to.
+            See <xref linkend="opt-systemd.sockets._name_.listenStreams"/>.
+          '';
+          default = [ "5400" ];
+        };
+        user = mkOption {
+          type = types.str;
+          description = ''
+            UNIX user to run the daemon as.
+            What permissions the daemon requires depends on
+            whether <literal>autotoss</literal> is enabled and which
+            commands are enabled for remote execution.
+          '';
+          default = "nobody";
+        };
+        extraArgs = mkOption {
+          type = with types; listOf str;
+          description = "Extra command-line arguments to pass to daemon.";
+          default = [ ];
+          example = [ "-autotoss" ];
+        };
+      };
+
+    };
+  };
+
+  config = mkIf (programCfg.enable or daemonCfg.enable) {
+
+    programs.nncp.settings = {
+      spool = mkDefault "/var/spool/nncp";
+      log = mkDefault "/var/spool/nncp/log";
+    };
+
+    environment = mkIf programCfg.enable {
+      systemPackages = [ pkgs.nncp ];
+      etc."nncp.hjson".source = nixosCfgFile;
+    };
+
+    users.groups.${programCfg.group} = { };
+    users.users.${daemonCfg.user} = { };
+
+    systemd.tmpfiles.rules = [
+      "d ${programCfg.settings.spool} 0770 root ${programCfg.group}"
+      "f ${programCfg.settings.log} 0770 root ${programCfg.group}"
+    ];
+
+    system.activationScripts.nncp = ''
+      nncp_generate_config() {
+        local prev_umask=$(umask)
+        umask u=rw
+        if [ ! -s "${statefulCfgFile}" ]; then
+          echo "generating NNCP keypairs"
+          ${pkgs.nncp}/bin/nncp-cfgnew -nocomments \
+            | ${pkgs.hjson-go}/bin/hjson-cli -c \
+            | ${pkgs.jq}/bin/jq 'del(.spool,.log,.neigh.self.exec)' \
+            > "${statefulCfgFile}"
+        fi
+        # merge configurations
+        ${pkgs.jq}/bin/jq --slurp '.[0]*.[1]' \
+          "${statefulCfgFile}" "${jsonCfgFile}" \
+          > "${nixosCfgFile}"
+        chown "root:${programCfg.group}" "${nixosCfgFile}"
+        chmod 0440 "${nixosCfgFile}"
+        umask $prev_umask
+      }
+      nncp_generate_config
+    '';
+
+    systemd.services."nncp-daemon@" = {
+      inherit (daemonCfg) enable;
+      description = "NNCP TCP syncronization daemon.";
+      documentation = [ "http://www.nncpgo.org/nncp_002ddaemon.html" ];
+      after = [ "network.target" ];
+      serviceConfig = {
+        ExecStart = ''
+          ${pkgs.nncp}/bin/nncp-daemon -quiet -ucspi -cfg "${nixosCfgFile}" ${
+            lib.strings.escapeShellArgs daemonCfg.extraArgs
+          }'';
+        User = daemonCfg.user;
+        Group = programCfg.group;
+        UMask = "0002";
+        StandardInput = "socket";
+        StandardOutput = "inherit";
+        StandardError = "journal";
+      };
+    };
+
+    systemd.sockets.nncp-daemon = {
+      inherit (daemonCfg) enable listenStreams;
+      description = "socket for NNCP TCP syncronization.";
+      conflicts = [ "nncp-daemon.service" ];
+      wantedBy = [ "sockets.target" ];
+      socketConfig.Accept = true;
+    };
+
+  };
+
+}
diff --git a/nixos/tests/nncp.nix b/nixos/tests/nncp.nix
new file mode 100644
index 000000000000..e1af0c43b0d8
--- /dev/null
+++ b/nixos/tests/nncp.nix
@@ -0,0 +1,75 @@
+import ./make-test-python.nix ({ pkgs, ... }: {
+  name = "nncp";
+  meta = with pkgs.lib.maintainers; { maintainers = [ ehmry ]; };
+
+  nodes = let
+    # normally the secrets are generated by the activation script, but here
+    # they are pre-computed and overlayed
+
+    aliceSecrets = {
+      id = "422ZG2642J5AOLHV2TZUMGANZY7M4EHDPQ6GSYG6ODBXYOQD4UJA";
+      exchpub = "3LOGN6R32FIKSSNO4SWRC353AQNQ3CY2YZ372MUR5UR7IQY3NRLA";
+      exchprv = "4Z3TAPPSBADV5VVRO65VQGFQ7EYKFSW44BNFMWRQU6LHN2OXAC5A";
+      signpub = "A7JGBSHREYKTF7JAWZORJFGIY6LZHVUXFZWZ2GJ3NADOKZSUOTAA";
+      signprv =
+        "FR2SD6H2PLRM4KAIQ3AZK5K3DQ6DUKGMYD77N6YSCZQA4A7TLHHAPUTAZDYSMFJS7UQLMXIUSTEMPF4T22LS43M5DE5WQBXFMZKHJQA";
+      noiseprv = "JQXKKL766CKV3URKKK56HCDIXZ5EQAYMB32KRCW5UXYUYTOWFADA";
+      noisepub = "MN2TNZFQ3FSUF52W75VZM45AAFL5DCQMIMVKTYHENF4OI47F4I5Q";
+    };
+    bobSecrets = {
+      id = "4KVQEZFUFAQIUHHF6OCONI4N7UXCYLBODSEFQDIAXQWS2D2WW56A";
+      exchpub = "YFGZ2RTXDKXAEIOMB7CN6MTXS5CB4WF44LXSNGCRAELG4KJNHIVQ";
+      exchprv = "ANVPFOOWEUYBLEG6DEWJNWTJ4QZIFW54TWWB7SIS7A2S7QYM2X2A";
+      signpub = "PWHSDT4G3CQHTCBVJOWHWUCDON6SCT7GCPVXUZWHKGJJSN3DBXTQ";
+      signprv =
+        "EE4VD3LQ2OWP3NSWMZHLWTA7C3GENH6SGQVR6FS2VF2TSCEENE6H3DZBZ6DNRIDZRA2UXLD3KBBXG7JBJ7TBH232M3DVDEUZG5RQ3ZY";
+      noiseprv = "MJQYK3O4FSCTMCQ5ZH56W554GISQ3ROWPYNY2A7LA3DGCM7SSISA";
+      noisepub = "ARTSI2JTRD2YIH52PVZ6QNASSSU7NDVV6OFZLSCYAVU52ZSFDUWQ";
+    };
+
+    toNeigh = x: { inherit (x) id exchpub signpub noisepub; };
+  in {
+
+    alice = { nodes, ... }: {
+      programs.nncp = {
+        enable = true;
+        settings = {
+          self = aliceSecrets; # only for testing
+          neigh = {
+            self = toNeigh aliceSecrets;
+            bob = toNeigh bobSecrets // {
+              addrs = {
+                testnet =
+                  "${nodes.bob.config.networking.primaryIPAddress}:5400";
+              };
+            };
+          };
+        };
+      };
+    };
+
+    bob = { ... }: {
+      networking.firewall.allowedTCPPorts = [ 5400 ];
+      programs.nncp = {
+        enable = true;
+        settings = {
+          self = bobSecrets;
+          neigh = {
+            self = toNeigh bobSecrets;
+            alice = toNeigh aliceSecrets // { incoming = "/tmp"; };
+          };
+        };
+      };
+      services.nncp.daemon.enable = true;
+    };
+  };
+
+  testScript = ''
+    start_all()
+    alice.succeed("nncp-stat")
+    bob.succeed("nncp-stat")
+    alice.succeed("echo hello nncp! | nncp-file - bob:msgfromalice")
+    alice.succeed("nncp-call bob")
+    bob.wait_until_succeeds("nncp-toss; cat /tmp/msgfromalice")
+  '';
+})
diff --git a/pkgs/tools/misc/nncp/default.nix b/pkgs/tools/misc/nncp/default.nix
index aafd310b3624..75bf2f37b7fa 100644
--- a/pkgs/tools/misc/nncp/default.nix
+++ b/pkgs/tools/misc/nncp/default.nix
@@ -6,6 +6,7 @@
 , perl
 , genericUpdater
 , writeShellScript
+, nixosTests
 }:
 
 stdenv.mkDerivation rec {
@@ -38,6 +39,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  passthru.tests.nncp-daemon = nixosTests.nncp;
+
   passthru.updateScript = genericUpdater {
     inherit pname version;
     versionLister = writeShellScript "nncp-versionLister" ''
