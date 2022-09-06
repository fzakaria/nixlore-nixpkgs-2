From: =?utf-8?q?St=C3=A9phan_Kochen?= <git@stephank.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/27] swift: remove NIX_BUILD_TOP
Date: Tue, 06 Sep 2022 08:32:44 +0000
Message-ID: <189977.patch.a4c8c87cb12a@nixpkgs.nixlore.dev>
In-Reply-To: <189977@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977/commits/a4c8c87cb12a9f7b381d2cfe1d212b101c1c1453
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/swift/compiler/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
index 55721fa65eb1..0612deb471d1 100644
--- a/pkgs/development/compilers/swift/compiler/default.nix
+++ b/pkgs/development/compilers/swift/compiler/default.nix
@@ -590,7 +590,7 @@ in stdenv.mkDerivation {
 
   preFixup = lib.optionalString stdenv.isLinux ''
     # This is cheesy, but helps the patchelf hook remove /build from RPATH.
-    cd $NIX_BUILD_TOP
+    cd $SWIFT_BUILD_ROOT/..
     mv build buildx
   '';
 
