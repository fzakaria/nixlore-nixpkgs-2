From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/79] nixos/tests/containers-next-imperative: ensure that imperative containers can be powered off without state issues
Date: Tue, 05 Oct 2021 19:46:57 +0000
Message-ID: <140669.patch.82a341965d5a@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/82a341965d5a766556a1b40399ffb3cc63014c04
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/containers-next-imperative.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/tests/containers-next-imperative.nix b/nixos/tests/containers-next-imperative.nix
index f36162f49148..70294b9381c6 100644
--- a/nixos/tests/containers-next-imperative.nix
+++ b/nixos/tests/containers-next-imperative.nix
@@ -236,6 +236,12 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         only_imperative.wait_until_succeeds("ping >&2 -c4 10.42.42.2")
         only_imperative.succeed("machinectl status foonet2 | grep 10.42.42.2")
 
+    with subtest("Reboot via machinectl(1)"):
+        only_imperative.succeed("machinectl poweroff foonet2")
+        only_imperative.wait_until_fails("ping >&2 -c4 10.42.42.2")
+        only_imperative.succeed("machinectl start foonet2")
+        only_imperative.wait_until_succeeds("ping >&2 -c4 10.42.42.2")
+
     only_imperative.shutdown()
     imperative_and_declarative.shutdown()
   '';
