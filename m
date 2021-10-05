From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/79] nixos/containers-next: add test for SSH inside a nspawn machine
Date: Tue, 05 Oct 2021 19:46:38 +0000
Message-ID: <140669.patch.aa7956b2bddd@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/aa7956b2bdddfa044a0596e5b12d18b295f87da9
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just another small testcase to confirm that the container's network
works fine.
---
 nixos/tests/containers-next.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/containers-next.nix b/nixos/tests/containers-next.nix
index adc99b6a7dfa..01fd426a6401 100644
--- a/nixos/tests/containers-next.nix
+++ b/nixos/tests/containers-next.nix
@@ -1,4 +1,7 @@
-import ./make-test-python.nix ({ pkgs, lib, ... }: {
+import ./make-test-python.nix ({ pkgs, lib, ... }: let
+  inherit (import ./ssh-keys.nix pkgs)
+    snakeOilPrivateKey snakeOilPublicKey;
+in {
   name = "container-tests";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ ma27 ];
@@ -170,6 +173,10 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         config = { pkgs, ... }: {
           networking.firewall.allowedTCPPorts = [ 80 ];
           systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
+          services.openssh.enable = true;
+          users.users.root.openssh.authorizedKeys.keys = [
+            snakeOilPublicKey
+          ];
           services.nginx = {
             enable = true;
             virtualHosts."localhost" = {
@@ -281,6 +288,14 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         client.wait_until_succeeds("ping fd24::2 -c3 >&2")
         client.succeed("curl -sSf 'http://[fd24::2]' | grep -q 'Welcome to nginx'")
 
+        client.succeed(
+            "cat ${snakeOilPrivateKey} > privkey.snakeoil"
+        )
+        client.succeed("chmod 600 privkey.snakeoil")
+        client.succeed(
+            "ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no -i privkey.snakeoil root@fd24::2 true"
+        )
+
     with subtest("machinectl reboot"):
         server.succeed("machinectl reboot container0")
         server.wait_until_succeeds("ping -4 container0 -c3 >&2")
