From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/networkd: test systemd.network.useDHCP
Date: Sat, 08 Jul 2023 00:50:37 +0000
Message-ID: <242158.patch.f19804d17a56@nixpkgs.nixlore.dev>
In-Reply-To: <242158@nixpkgs.nixlore.dev>
References: <242158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242158/commits/f19804d17a568e4450e0ff586f34563adef052e3
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/systemd-initrd-networkd.nix | 47 +++++++++++++++----------
 1 file changed, 29 insertions(+), 18 deletions(-)

diff --git a/nixos/tests/systemd-initrd-networkd.nix b/nixos/tests/systemd-initrd-networkd.nix
index 8376276d8f63..f996a6fecf93 100644
--- a/nixos/tests/systemd-initrd-networkd.nix
+++ b/nixos/tests/systemd-initrd-networkd.nix
@@ -19,33 +19,43 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         inherit script;
       };
     };
-  in {
-    basic = { ... }: {
+    connectivityCheckModule = { ... }: {
       boot.initrd.network.enable = true;
 
       boot.initrd.systemd = {
         enable = true;
         # Enable network-online to fail the test in case of timeout
-        network.wait-online.timeout = 10;
+        network.wait-online.timeout = 200;
         network.wait-online.anyInterface = true;
         targets.network-online.requiredBy = [ "initrd.target" ];
         services.systemd-networkd-wait-online.requiredBy =
           [ "network-online.target" ];
 
-          initrdBin = [ pkgs.iproute2 pkgs.iputils pkgs.gnugrep ];
-          services.check = {
-            requiredBy = [ "initrd.target" ];
-            before = [ "initrd.target" ];
-            after = [ "network-online.target" ];
-            serviceConfig.Type = "oneshot";
-            path = [ pkgs.iproute2 pkgs.iputils pkgs.gnugrep ];
-            script = ''
-              ip addr | grep 10.0.2.15 || exit 1
-              ping -c1 10.0.2.2 || exit 1
-            '';
-          };
+        initrdBin = [ pkgs.iproute2 pkgs.iputils pkgs.gnugrep ];
+        services.check = {
+          requiredBy = [ "initrd.target" ];
+          before = [ "initrd.target" ];
+          after = [ "network-online.target" ];
+          serviceConfig.Type = "oneshot";
+          path = [ pkgs.iproute2 pkgs.iputils pkgs.gnugrep ];
+          script = ''
+            ip addr >&2
+            ip addr | grep 10.0.2.15 || exit 1
+            ping -c1 10.0.2.2 || exit 1
+          '';
+        };
       };
     };
+  in {
+    basic = connectivityCheckModule;
+
+    # Does initrd networkd still get configured correctly when
+    # stage2 uses NetworkManager?
+    withNetworkManager = { ... }: {
+      imports = [ connectivityCheckModule ];
+      networking.networkmanager.enable = true;
+      boot.initrd.systemd.network.useDHCP = true;
+    };
 
     doFlush = mkFlushTest true ''
       if ip addr | grep 10.0.2.15; then
@@ -68,8 +78,9 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     doFlush.wait_for_unit("multi-user.target")
     dontFlush.wait_for_unit("multi-user.target")
     # Make sure the systemd-network user was set correctly in initrd
-    basic.succeed("[ $(stat -c '%U,%G' /run/systemd/netif/links) = systemd-network,systemd-network ]")
-    basic.succeed("ip addr show >&2")
-    basic.succeed("ip route show >&2")
+    for machine in [ basic, withNetworkManager ]:
+      machine.succeed("[ $(stat -c '%U,%G' /run/systemd/netif/links) = systemd-network,systemd-network ]")
+      machine.succeed("ip addr show >&2")
+      machine.succeed("ip route show >&2")
   '';
 })
