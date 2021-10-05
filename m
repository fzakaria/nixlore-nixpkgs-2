From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/79] nixos/tests/containers-next: add testcase for custom `ResolvConf`-setting
Date: Tue, 05 Oct 2021 19:46:54 +0000
Message-ID: <140669.patch.62e452090531@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/62e452090531891eecc78370801a4e7a37c22f0d
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/containers-next.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/containers-next.nix b/nixos/tests/containers-next.nix
index be6c4930a488..ea0aef25f5c9 100644
--- a/nixos/tests/containers-next.nix
+++ b/nixos/tests/containers-next.nix
@@ -210,6 +210,12 @@ in {
           systemd.network.networks."20-host0".networkConfig.DNS = "fd24::1";
         };
       };
+      container2 = {
+        zone = "foo";
+        network.v6.addrPool = lib.mkForce [];
+        network.v4.addrPool = lib.mkForce [];
+        network.v4.static.containerPool = [ "10.100.200.11/24" ];
+      };
       publicnet = {};
 
       ephemeral = {
@@ -218,6 +224,8 @@ in {
       };
     };
 
+    systemd.nspawn.container2.execConfig.ResolvConf = "bind-host";
+
     systemd.nspawn.publicnet.networkConfig.VirtualEthernet = "no";
 
     nixos.containers.zones = {
@@ -255,12 +263,7 @@ in {
     # proxies NDP traffic of container IPs.
     services.ndppd = {
       enable = true;
-      #proxies.ve-container0.rules."fd24::1/64" = {};
-      #proxies.ve-container0.rules."fd24::2/64" = {};
-      #proxies.ve-container0.rules."fd24::3/64" = {};
-      #proxies.eth1.rules."fd24::1/64" = {};
       proxies.eth1.rules."fd24::2/64" = {};
-      #proxies.eth1.rules."fd24::3/64" = {};
     };
 
     programs.mtr.enable = true;
@@ -311,7 +314,7 @@ in {
             "cat ${snakeOilPrivateKey} > privkey.snakeoil"
         )
         client.succeed("chmod 600 privkey.snakeoil")
-        client.succeed(
+        client.wait_until_succeeds(
             "ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no -i privkey.snakeoil root@fd24::2 true"
         )
 
@@ -339,6 +342,10 @@ in {
             "systemd-run -M container1 --pty --quiet -- /bin/sh --login -c 'resolvectl query client.lan | grep fd23::1' >&2"
         )
 
+        server.succeed(
+            "systemd-run -M container2 --pty --quiet /bin/sh --login -c 'resolvectl query container2 | grep 127.0.0.2' >&2"
+        )
+
     with subtest("MACVLANs"):
         macvlan.wait_until_succeeds("ping 192.168.2.2 -c3 >&2")
         macvlan.wait_until_succeeds("ping 192.168.2.5 -c3 >&2")
