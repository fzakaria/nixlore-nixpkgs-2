From: "Daniel Hill" <daniel@gluo.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] bcachefs-tools: remove unnecessary dependency on valgrind
Date: Fri, 22 Sep 2023 07:59:08 +0000
Message-ID: <256638.patch.80f7eaeac7a8@nixpkgs.nixlore.dev>
In-Reply-To: <256638@nixpkgs.nixlore.dev>
References: <256638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256638/commits/80f7eaeac7a87cfa9c8695b9290b45512c90eb3f
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/bcachefs-tools/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
index 81152d144aa9..6dba01bb5159 100644
--- a/pkgs/tools/filesystems/bcachefs-tools/default.nix
+++ b/pkgs/tools/filesystems/bcachefs-tools/default.nix
@@ -12,7 +12,6 @@
 , lz4
 , attr
 , udev
-, valgrind
 , nixosTests
 , fuse3
 , cargo
@@ -71,7 +70,6 @@ in stdenv.mkDerivation {
 
   doCheck = false; # needs bcachefs module loaded on builder
   checkFlags = [ "BCACHEFS_TEST_USE_VALGRIND=no" ];
-  nativeCheckInputs = [ valgrind ];
 
   makeFlags = [
     "PREFIX=${placeholder "out"}"
