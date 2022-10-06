From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/common/bind-dns.nix: init
Date: Thu, 06 Oct 2022 15:09:10 +0000
Message-ID: <194765.patch.5d1dcfc3d513@nixpkgs.nixlore.dev>
In-Reply-To: <194765@nixpkgs.nixlore.dev>
References: <194765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194765/commits/5d1dcfc3d513421d85615e9f537e927a200ca16d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix            |   1 +
 nixos/tests/common/bind-dns-test.nix | 110 +++++++++++++++++++++++++++
 nixos/tests/common/bind-dns.nix      |  83 ++++++++++++++++++++
 3 files changed, 194 insertions(+)
 create mode 100644 nixos/tests/common/bind-dns-test.nix
 create mode 100644 nixos/tests/common/bind-dns.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8ec73cc05c86..a6a2dc999a2c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -88,6 +88,7 @@ in {
   beanstalkd = handleTest ./beanstalkd.nix {};
   bees = handleTest ./bees.nix {};
   bind = handleTest ./bind.nix {};
+  bind-test-module-test = runTest ./common/bind-dns-test.nix;
   bird = handleTest ./bird.nix {};
   bitcoind = handleTest ./bitcoind.nix {};
   bittorrent = handleTest ./bittorrent.nix {};
diff --git a/nixos/tests/common/bind-dns-test.nix b/nixos/tests/common/bind-dns-test.nix
new file mode 100644
index 000000000000..b45084ceac11
--- /dev/null
+++ b/nixos/tests/common/bind-dns-test.nix
@@ -0,0 +1,110 @@
+/*
+  This tests ./bind-dns.nix, so it is a test for test-support code.
+
+  Bind itself is tested in ../bind.nix.
+*/
+{ lib, ... }: {
+  name = "testsupport-bind-dns-test";
+  meta.maintainers = with lib.maintainers; [ roberth ];
+
+  imports = [ ./bind-dns.nix ];
+
+  defaults = { pkgs, ... }: {
+    environment.systemPackages = [ ];
+    virtualisation.memorySize = 256; # no demanding programs, so this can be low
+
+    # Make sure we don't accidentally test the hosts file
+    networking.hostFiles = lib.mkForce [
+      (pkgs.writeText "dead-simple-etc-hosts" ''
+        127.0.0.1 localhost
+      '')
+    ];
+  };
+
+  nodes.simple = { };
+  nodes.hostname = {
+    networking.hostName = "custom-hostname";
+    system.name = "hostname";
+  };
+  nodes.overridedns = { config, ... }: {
+    networking.bindZoneRules = lib.mkForce ''
+      overriddendns. IN A ${config.networking.primaryIPAddress}
+    '';
+  };
+  nodes.extradns = { config, ... }: {
+    networking.bindZoneRules = ''
+      an-extra-name. IN A ${config.networking.primaryIPAddress}
+    '';
+  };
+  nodes.indomain = {
+    networking.domain = "thedomain";
+  };
+
+  testScript = { nodes, ... }: ''
+    start_all()
+
+    dns.wait_for_unit("network-online.target")
+    dns.wait_for_unit("bind.service")
+    dns.wait_for_open_port(53)
+    simple.wait_for_unit("network-online.target")
+
+    # Make sure that a helpful test framework + helpful host command can not
+    # ruin the test, and our override works (dead-simple-etc-hosts).
+    simple.succeed("""
+      ! grep custom-hostname /etc/hosts
+      """)
+
+    # record is present on server
+    simple.succeed("""
+      host simple ${nodes.dns.networking.primaryIPAddress} \
+        | tee /dev/stderr \
+        | grep 'simple has address ${nodes.simple.networking.primaryIPAddress}'
+      """)
+
+    # simple can resolve itself without specifying server
+    simple.succeed("""
+      host simple \
+        | tee /dev/stderr \
+        | grep 'simple has address ${nodes.simple.networking.primaryIPAddress}'
+      """)
+
+    # simple can be resolved on a different host (without specifying server)
+    hostname.succeed("""
+      host simple \
+        | tee /dev/stderr \
+        | grep 'simple has address ${nodes.simple.networking.primaryIPAddress}'
+      """)
+
+    # custom-hostname can be resolved on a different host (without specifying server)
+    simple.succeed("""
+      host custom-hostname \
+        | tee /dev/stderr \
+        | grep 'custom-hostname has address ${nodes.hostname.networking.primaryIPAddress}'
+      """)
+
+    simple.succeed("""
+      ! host overridedns
+      """)
+    simple.succeed("""
+      host overriddendns
+      """)
+
+    simple.succeed("""
+      host extradns \
+        | tee /dev/stderr \
+        | grep 'extradns has address ${nodes.extradns.networking.primaryIPAddress}'
+      """)
+    simple.succeed("""
+      host an-extra-name \
+        | tee /dev/stderr \
+        | grep 'an-extra-name has address ${nodes.extradns.networking.primaryIPAddress}'
+      """)
+
+    simple.succeed("""
+      host indomain.thedomain \
+        | tee /dev/stderr \
+        | grep 'indomain.thedomain has address ${nodes.indomain.networking.primaryIPAddress}'
+      """)
+
+  '';
+}
diff --git a/nixos/tests/common/bind-dns.nix b/nixos/tests/common/bind-dns.nix
new file mode 100644
index 000000000000..22165c723fee
--- /dev/null
+++ b/nixos/tests/common/bind-dns.nix
@@ -0,0 +1,83 @@
+/*
+  A NixOS test module that provides a DNS server and configures it on all nodes.
+*/
+{ config, lib, ... }:
+let
+
+  inherit (lib)
+    concatMapStringsSep
+    mkOption types
+    ;
+
+  cfg = config.dns;
+
+in
+{
+
+  options = {
+    dns.nodeName = mkOption {
+      description = ''
+        The `<name>` in `nodes.<name>` for the DNS server.
+      '';
+      type = types.str;
+      default = "dns";
+    };
+  };
+
+  config = {
+
+    nodes.${cfg.nodeName} = { nodes, pkgs, ... }: {
+      networking.firewall.allowedUDPPorts = [ 53 ];
+      services.bind.enable = true;
+      services.bind.extraOptions = "empty-zones-enable no;";
+      services.bind.zones = [{
+        name = ".";
+        master = true;
+        file = pkgs.writeText "root.zone" ''
+          $TTL 3600
+          . IN SOA ${cfg.nodeName}. ${cfg.nodeName}. ( 1 8 2 4 1 )
+          . IN NS ${cfg.nodeName}.
+          ${concatMapStringsSep
+            "\n"
+            (node: "${node.networking.bindZoneRules}")
+            (builtins.attrValues nodes)
+          }
+        '';
+      }];
+    };
+
+    defaults = { nodes, config, options, ... }: {
+      options = {
+        networking.bindZoneRules = mkOption {
+          type = types.lines;
+          description = ''
+            This node's contribution to the bind DNS server config that's in the test network.
+
+            NixOS specialisations are ignored.
+
+            The default is defined with regular priority, so that it is merged with normal definitions. Use `lib.mkForce` to replace the default.
+          '';
+          defaultText = "\"\${if domain == null then hostName else fqdn}. IN A \${config.networking.primaryIPAddress}\"";
+        };
+      };
+      config =
+        let
+          # TODO apply https://github.com/NixOS/nixpkgs/pull/194759
+          fqdn =
+            if config.networking.domain == null
+            then config.networking.hostName
+            else config.networking.fqdn;
+        in
+        {
+          networking.dhcpcd.enable = false;
+          environment.etc."resolv.conf".text = ''
+            nameserver ${nodes.${cfg.nodeName}.networking.primaryIPAddress}
+          '';
+          networking.bindZoneRules =
+            "${fqdn}. IN A ${config.networking.primaryIPAddress}";
+        };
+    };
+
+  };
+
+}
