From: "Vincent Haupert" <vincent@yaxi.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixosTests.envoy: use port 80 to test `CAP_NET_BIND_SERVICE`
Date: Thu, 09 Feb 2023 12:01:45 +0000
Message-ID: <215503.patch.2397186e5186@nixpkgs.nixlore.dev>
In-Reply-To: <215503@nixpkgs.nixlore.dev>
References: <215503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215503/commits/2397186e5186e58c8d05b0361e14adb61c93663f
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/envoy.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/envoy.nix b/nixos/tests/envoy.nix
index 9d2c32ce102f..a14c1fca3bb5 100644
--- a/nixos/tests/envoy.nix
+++ b/nixos/tests/envoy.nix
@@ -13,7 +13,7 @@ import ./make-test-python.nix ({ pkgs, lib, ...} : {
           socket_address = {
             protocol = "TCP";
             address = "127.0.0.1";
-            port_value = 9901;
+            port_value = 80;
           };
         };
       };
@@ -27,7 +27,7 @@ import ./make-test-python.nix ({ pkgs, lib, ...} : {
   testScript = ''
     machine.start()
     machine.wait_for_unit("envoy.service")
-    machine.wait_for_open_port(9901)
-    machine.wait_until_succeeds("curl -fsS localhost:9901/ready")
+    machine.wait_for_open_port(80)
+    machine.wait_until_succeeds("curl -fsS localhost:80/ready")
   '';
 })
