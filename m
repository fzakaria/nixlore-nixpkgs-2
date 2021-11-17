From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] etcd: set nixos tests at symlinkjoin
Date: Wed, 17 Nov 2021 01:06:39 +0000
Message-ID: <146331.patch.94750bb69f70@nixpkgs.nixlore.dev>
In-Reply-To: <146331@nixpkgs.nixlore.dev>
References: <146331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146331/commits/94750bb69f70b8a6b0bfc462f9225a71a31cdd6a
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/etcd/3.5.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/etcd/3.5.nix b/pkgs/servers/etcd/3.5.nix
index 643eafaa3534..6420ca87f3a5 100644
--- a/pkgs/servers/etcd/3.5.nix
+++ b/pkgs/servers/etcd/3.5.nix
@@ -39,8 +39,6 @@ let
     ldflags = [ "-X go.etcd.io/etcd/api/v3/version.GitSHA=GitNotFound" ];
 
     meta = commonMeta;
-
-    passthru.tests = { inherit (nixosTests) etcd etcd-cluster; };
   };
 
   etcdutl = buildGoModule rec {
@@ -76,6 +74,8 @@ symlinkJoin {
   version = etcdVersion;
   meta = commonMeta;
 
+  passthru.tests = { inherit (nixosTests) etcd etcd-cluster; };
+
   paths = [
     etcdserver
     etcdutl
