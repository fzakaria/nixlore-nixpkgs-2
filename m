From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] nixos/tests/etcd: add new package version into tests
Date: Wed, 17 Nov 2021 01:06:34 +0000
Message-ID: <146331.patch.7a579503ef9e@nixpkgs.nixlore.dev>
In-Reply-To: <146331@nixpkgs.nixlore.dev>
References: <146331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146331/commits/7a579503ef9e8f3af98277ecc7412a7b5d9894bd
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/etcd.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/etcd.nix b/nixos/tests/etcd.nix
index 702bbb668f57..9844cbb1c0c2 100644
--- a/nixos/tests/etcd.nix
+++ b/nixos/tests/etcd.nix
@@ -10,6 +10,7 @@ import ./make-test-python.nix ({ pkgs, ... } : {
   nodes = {
     node = { ... }: {
       services.etcd.enable = true;
+      services.etcd.package = pkgs.etcd_3_4;
     };
   };
 
@@ -19,7 +20,7 @@ import ./make-test-python.nix ({ pkgs, ... } : {
         node.wait_for_unit("etcd.service")
 
     with subtest("should write and read some values to etcd"):
-        node.succeed("etcdctl set /foo/bar 'Hello world'")
+        node.succeed("etcdctl put /foo/bar 'Hello world'")
         node.succeed("etcdctl get /foo/bar | grep 'Hello world'")
   '';
 })
