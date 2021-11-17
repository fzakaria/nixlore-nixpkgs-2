From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] etcd: move tests to 3.5
Date: Wed, 17 Nov 2021 01:06:37 +0000
Message-ID: <146331.patch.f9a63c711c2d@nixpkgs.nixlore.dev>
In-Reply-To: <146331@nixpkgs.nixlore.dev>
References: <146331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146331/commits/f9a63c711c2d150dade92c0d5b1a3fc5013d0397
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/etcd/3.3.nix | 4 +---
 pkgs/servers/etcd/3.5.nix | 4 +++-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/etcd/3.3.nix b/pkgs/servers/etcd/3.3.nix
index 4dbe69329725..2f2519efc9a8 100644
--- a/pkgs/servers/etcd/3.3.nix
+++ b/pkgs/servers/etcd/3.3.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoPackage, fetchFromGitHub, nixosTests }:
+{ lib, buildGoPackage, fetchFromGitHub }:
 
 buildGoPackage rec {
   pname = "etcd";
@@ -24,8 +24,6 @@ buildGoPackage rec {
     install -Dm755 bin/* bin/functional/cmd/* -t $out/bin
   '';
 
-  passthru.tests = { inherit (nixosTests) etcd etcd-cluster; };
-
   meta = with lib; {
     description = "Distributed reliable key-value store for the most critical data of a distributed system";
     license = licenses.asl20;
diff --git a/pkgs/servers/etcd/3.5.nix b/pkgs/servers/etcd/3.5.nix
index ff07116e2bd2..643eafaa3534 100644
--- a/pkgs/servers/etcd/3.5.nix
+++ b/pkgs/servers/etcd/3.5.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub, symlinkJoin }:
+{ lib, buildGoModule, fetchFromGitHub, symlinkJoin, nixosTests }:
 
 let
   etcdVersion = "3.5.4";
@@ -39,6 +39,8 @@ let
     ldflags = [ "-X go.etcd.io/etcd/api/v3/version.GitSHA=GitNotFound" ];
 
     meta = commonMeta;
+
+    passthru.tests = { inherit (nixosTests) etcd etcd-cluster; };
   };
 
   etcdutl = buildGoModule rec {
