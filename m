From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/tests/k3s: cleanly shutdown on test success
Date: Sun, 24 Oct 2021 01:32:34 +0000
Message-ID: <142706.patch.3210ce7784cb@nixpkgs.nixlore.dev>
In-Reply-To: <142706@nixpkgs.nixlore.dev>
References: <142706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142706/commits/3210ce7784cb462659e7b0d29db8c40bd7b7e99f
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When this test was written, I don't think the explicit '.shutdown' was
required, but it is now. Do so.
---
 nixos/tests/k3s.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/k3s.nix b/nixos/tests/k3s.nix
index 494a3b68b59d..3d1584fa2e2a 100644
--- a/nixos/tests/k3s.nix
+++ b/nixos/tests/k3s.nix
@@ -8,9 +8,9 @@ let
     contents = with pkgs; [ tini coreutils busybox ];
     config.Entrypoint = [ "/bin/tini" "--" "/bin/sleep" "inf" ];
   };
+  # Don't use the default service account because there's a race where it may
+  # not be created yet; make our own instead.
   testPodYaml = pkgs.writeText "test.yml" ''
-    # Don't use the default service account because there's a race where it may
-    # not be created yet; make our own instead.
     apiVersion: v1
     kind: ServiceAccount
     metadata:
@@ -38,7 +38,7 @@ in
   nodes = {
     k3s =
       { pkgs, ... }: {
-        environment.systemPackages = [ pkgs.k3s pkgs.gzip ];
+        environment.systemPackages = with pkgs; [ k3s gzip ];
 
         # k3s uses enough resources the default vm fails.
         virtualisation.memorySize = pkgs.lib.mkDefault 1536;
@@ -74,5 +74,8 @@ in
 
     k3s.succeed("k3s kubectl apply -f ${testPodYaml}")
     k3s.succeed("k3s kubectl wait --for 'condition=Ready' pod/test")
+    k3s.succeed("k3s kubectl delete -f ${testPodYaml}")
+
+    k3s.shutdown()
   '';
 })
