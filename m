From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests: fix nix-serve path
Date: Fri, 03 Dec 2021 17:55:15 +0000
Message-ID: <148485.patch.fdbcb5192b4b@nixpkgs.nixlore.dev>
In-Reply-To: <148485@nixpkgs.nixlore.dev>
References: <148485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148485/commits/fdbcb5192b4b8b1682f1470be1d0a84597f92012
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/tests: rename nix-ssh-serve to nix-serve-ssh

nixos/tests/nix-serve-ssh: add --experimental-features

nixos-serve: add nix-serve-ssh to passthru.tests
(cherry picked from commit d87d5731d5bcd495d7a4087949b0fbec4841b972)
---
 nixos/tests/all-tests.nix                     |  4 +-
 nixos/tests/nix-serve-ssh.nix                 | 45 +++++++++++++++++++
 nixos/tests/nix-ssh-serve.nix                 | 45 -------------------
 .../package-management/nix-serve/default.nix  |  5 ++-
 4 files changed, 51 insertions(+), 48 deletions(-)
 create mode 100644 nixos/tests/nix-serve-ssh.nix
 delete mode 100644 nixos/tests/nix-ssh-serve.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index ab107dfdcff7..9172a7996434 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -315,8 +315,8 @@ in
   nginx-sso = handleTest ./nginx-sso.nix {};
   nginx-variants = handleTest ./nginx-variants.nix {};
   nitter = handleTest ./nitter.nix {};
-  nix-serve = handleTest ./nix-ssh-serve.nix {};
-  nix-ssh-serve = handleTest ./nix-ssh-serve.nix {};
+  nix-serve = handleTest ./nix-serve.nix {};
+  nix-serve-ssh = handleTest ./nix-serve-ssh.nix {};
   nixops = handleTest ./nixops/default.nix {};
   nixos-generate-config = handleTest ./nixos-generate-config.nix {};
   node-red = handleTest ./node-red.nix {};
diff --git a/nixos/tests/nix-serve-ssh.nix b/nixos/tests/nix-serve-ssh.nix
new file mode 100644
index 000000000000..03f83542c7c1
--- /dev/null
+++ b/nixos/tests/nix-serve-ssh.nix
@@ -0,0 +1,45 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }:
+let inherit (import ./ssh-keys.nix pkgs)
+      snakeOilPrivateKey snakeOilPublicKey;
+    ssh-config = builtins.toFile "ssh.conf" ''
+      UserKnownHostsFile=/dev/null
+      StrictHostKeyChecking=no
+    '';
+in
+   { name = "nix-ssh-serve";
+     meta.maintainers = [ lib.maintainers.shlevy ];
+     nodes =
+       { server.nix.sshServe =
+           { enable = true;
+             keys = [ snakeOilPublicKey ];
+             protocol = "ssh-ng";
+           };
+         server.nix.package = pkgs.nix;
+         client.nix.package = pkgs.nix;
+       };
+     testScript = ''
+       start_all()
+
+       client.succeed("mkdir -m 700 /root/.ssh")
+       client.succeed(
+           "cat ${ssh-config} > /root/.ssh/config"
+       )
+       client.succeed(
+           "cat ${snakeOilPrivateKey} > /root/.ssh/id_ecdsa"
+       )
+       client.succeed("chmod 600 /root/.ssh/id_ecdsa")
+
+       client.succeed("nix-store --add /etc/machine-id > mach-id-path")
+
+       server.wait_for_unit("sshd")
+
+       client.fail("diff /root/other-store$(cat mach-id-path) /etc/machine-id")
+       # Currently due to shared store this is a noop :(
+       client.succeed("nix copy --to ssh-ng://nix-ssh@server $(cat mach-id-path)")
+       client.succeed(
+           "nix-store --realise $(cat mach-id-path) --store /root/other-store --substituters ssh-ng://nix-ssh@server"
+       )
+       client.succeed("diff /root/other-store$(cat mach-id-path) /etc/machine-id")
+     '';
+   }
+)
diff --git a/nixos/tests/nix-ssh-serve.nix b/nixos/tests/nix-ssh-serve.nix
deleted file mode 100644
index 03f83542c7c1..000000000000
--- a/nixos/tests/nix-ssh-serve.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-import ./make-test-python.nix ({ pkgs, lib, ... }:
-let inherit (import ./ssh-keys.nix pkgs)
-      snakeOilPrivateKey snakeOilPublicKey;
-    ssh-config = builtins.toFile "ssh.conf" ''
-      UserKnownHostsFile=/dev/null
-      StrictHostKeyChecking=no
-    '';
-in
-   { name = "nix-ssh-serve";
-     meta.maintainers = [ lib.maintainers.shlevy ];
-     nodes =
-       { server.nix.sshServe =
-           { enable = true;
-             keys = [ snakeOilPublicKey ];
-             protocol = "ssh-ng";
-           };
-         server.nix.package = pkgs.nix;
-         client.nix.package = pkgs.nix;
-       };
-     testScript = ''
-       start_all()
-
-       client.succeed("mkdir -m 700 /root/.ssh")
-       client.succeed(
-           "cat ${ssh-config} > /root/.ssh/config"
-       )
-       client.succeed(
-           "cat ${snakeOilPrivateKey} > /root/.ssh/id_ecdsa"
-       )
-       client.succeed("chmod 600 /root/.ssh/id_ecdsa")
-
-       client.succeed("nix-store --add /etc/machine-id > mach-id-path")
-
-       server.wait_for_unit("sshd")
-
-       client.fail("diff /root/other-store$(cat mach-id-path) /etc/machine-id")
-       # Currently due to shared store this is a noop :(
-       client.succeed("nix copy --to ssh-ng://nix-ssh@server $(cat mach-id-path)")
-       client.succeed(
-           "nix-store --realise $(cat mach-id-path) --store /root/other-store --substituters ssh-ng://nix-ssh@server"
-       )
-       client.succeed("diff /root/other-store$(cat mach-id-path) /etc/machine-id")
-     '';
-   }
-)
diff --git a/pkgs/tools/package-management/nix-serve/default.nix b/pkgs/tools/package-management/nix-serve/default.nix
index 93e240ad3463..d9faea9cea4d 100644
--- a/pkgs/tools/package-management/nix-serve/default.nix
+++ b/pkgs/tools/package-management/nix-serve/default.nix
@@ -37,7 +37,10 @@ stdenv.mkDerivation {
                 --add-flags $out/libexec/nix-serve/nix-serve.psgi
   '';
 
-  passthru.tests.nix-serve = nixosTests.nix-serve;
+  passthru.tests = {
+    nix-serve = nixosTests.nix-serve;
+    nix-serve-ssh = nixosTests.nix-serve-ssh;
+  };
 
   meta = {
     homepage = "https://github.com/edolstra/nix-serve";
