From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jose.lafuente@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tmate-ssh-server: fix tests
Date: Wed, 21 Sep 2022 15:57:32 +0000
Message-ID: <192270.patch.0627875e671c@nixpkgs.nixlore.dev>
In-Reply-To: <192270@nixpkgs.nixlore.dev>
References: <192270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192270/commits/0627875e671c0e2660ccb9236513ec0209b6c0a6
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason running the tests with
nix run .#nixosTests.tmate-ssh-server.driver
worked, but running with
nix-build ./nixos/release.nix -A tests.tmate-ssh-server
did not.
---
 .../services/networking/tmate-ssh-server.nix  |  4 +--
 nixos/tests/tmate-ssh-server.nix              | 28 +++++++++++++++++--
 2 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/tmate-ssh-server.nix b/nixos/modules/services/networking/tmate-ssh-server.nix
index 1db4f6e562e1..1707b18cb591 100644
--- a/nixos/modules/services/networking/tmate-ssh-server.nix
+++ b/nixos/modules/services/networking/tmate-ssh-server.nix
@@ -45,9 +45,7 @@ in
     openFirewall = mkOption {
       type = types.bool;
       default = true;
-      description = ''
-        Whether to automatically open the specified ports in the firewall.
-      '';
+      description = mdDoc "Whether to automatically open the specified ports in the firewall.";
     };
 
     advertisedPort = mkOption {
diff --git a/nixos/tests/tmate-ssh-server.nix b/nixos/tests/tmate-ssh-server.nix
index f51f09760896..e7f94db9bfcf 100644
--- a/nixos/tests/tmate-ssh-server.nix
+++ b/nixos/tests/tmate-ssh-server.nix
@@ -1,4 +1,21 @@
 import ./make-test-python.nix ({ pkgs, lib, ... }:
+let
+  inherit (import ./ssh-keys.nix pkgs)
+    snakeOilPrivateKey snakeOilPublicKey;
+
+  setUpPrivateKey = name: ''
+    ${name}.succeed(
+        "mkdir -p /root/.ssh",
+        "chown 700 /root/.ssh",
+        "cat '${snakeOilPrivateKey}' > /root/.ssh/id_snakeoil",
+        "chown 600 /root/.ssh/id_snakeoil",
+    )
+    ${name}.wait_for_file("/root/.ssh/id_snakeoil")
+  '';
+
+  sshOpts = "-oStrictHostKeyChecking=no -oUserKnownHostsFile=/dev/null -oIdentityFile=/root/.ssh/id_snakeoil";
+
+in
 {
   name = "tmate-ssh-server";
   nodes =
@@ -11,9 +28,11 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
       };
       client = { ... }: {
         environment.systemPackages = [ pkgs.tmate ];
+        services.openssh.enable = true;
+        users.users.root.openssh.authorizedKeys.keys = [ snakeOilPublicKey ];
       };
       client2 = { ... }: {
-        environment.systemPackages = [ pkgs.tmate pkgs.openssh ];
+        environment.systemPackages = [ pkgs.openssh ];
       };
     };
   testScript = ''
@@ -25,9 +44,12 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
     server.wait_for_file("/etc/tmate-ssh-server-keys/ssh_host_rsa_key.pub")
     server.succeed("tmate-client-config > /tmp/tmate.conf")
     server.wait_for_file("/tmp/tmate.conf")
-    server.copy_from_vm("/tmp/tmate.conf")
 
-    client.copy_from_host("tmate.conf", "/tmp/tmate.conf")
+    ${setUpPrivateKey "server"}
+    client.wait_for_unit("sshd.service")
+    client.wait_for_open_port(22)
+    server.succeed("scp ${sshOpts} /tmp/tmate.conf client:/tmp/tmate.conf")
+
     client.wait_for_file("/tmp/tmate.conf")
     client.send_chars("root\n")
     client.sleep(2)
