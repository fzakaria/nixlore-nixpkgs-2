From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lib/testing: allow overriding `virtualisation.test.nodeNumber`
Date: Tue, 14 Mar 2023 13:50:12 +0000
Message-ID: <221173.patch.94adde025465@nixpkgs.nixlore.dev>
In-Reply-To: <221173@nixpkgs.nixlore.dev>
References: <221173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221173/commits/94adde0254655327e33ec8fb4214fe4db2e39647
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Say you have a VM test with two nodes, but only one node is started and
eventually switched to the config of the other, i.e.

    nixosTest {
      name = "foobar";
      nodes = {
        node1 = {};
        node2 = {};
      };
      testScript = { nodes, ... }: ''
        node1.start()
        node1.succeed("${nodes.node2.config.system.build.toplevel}/bin/switch-to-configuration test")
      '';
    }

then you'll end up with another IP (i.e. `192.168.1.2` instead of
`192.168.1.1` on `node1` in the example above). This can be a problem
when writing a test where a node's configuration must be changed while
running and the IP must remain stable.

The workaround I ended up with was

    virtualisation.test.nodeNumber = lib.mkForce 1;

However this option is read-only, so currently this breaks with an
evaluation error.

Since I haven't found a trivial way to override
`virtualisation.test.nodeNumber` (another module
redefining the option isn't accepted[1]), I figured it's OK to drop the
immutability here.

[1] I tried to work around like this:

        let
          hackhack.options.virtualisation.test.nodeNumber = lib.mkOption {
            type = lib.types.int;
            default = 23;
          };
        in nixosTest {
          # ...
          nodes.node1.imports = [ hackhack ];
        }

    But it broke with the following error:

        error: The option `nodes.cfssl.virtualisation.test.nodeNumber' in `makeTest parameters' is already declared in `/home/ma27/Projects/mf-admin/nixpkgs/nixos/lib/testing/network.nix, via option extraBaseModules'.
---
 nixos/lib/testing/network.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/testing/network.nix b/nixos/lib/testing/network.nix
index 04ea9a2bc9f7..cb6b05d7d3f5 100644
--- a/nixos/lib/testing/network.nix
+++ b/nixos/lib/testing/network.nix
@@ -82,7 +82,12 @@ let
       virtualisation.test.nodeNumber = mkOption {
         internal = true;
         type = types.int;
-        readOnly = true;
+        # Allow overriding the nodeNumber. Useful when having e.g.
+        # two nodes in a test, but only one is booted. After that,
+        # the first node does a switch-to-configuration to the config of the second
+        # node (e.g. `<nixpkgs/nixos/tests/switch-test.nix>`), but you want to have
+        # stable IPs between the switch.
+        # readOnly = true;
         default = nodeNumbers.${config.virtualisation.test.nodeName};
         description = mdDoc ''
           A unique number assigned for each node in `nodes`.
