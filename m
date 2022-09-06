From: =?utf-8?q?St=C3=A9phan_Kochen?= <git@stephank.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/27] swift: remove internal wrapperParams arg
Date: Tue, 06 Sep 2022 08:32:46 +0000
Message-ID: <189977.patch.72ba29367503@nixpkgs.nixlore.dev>
In-Reply-To: <189977@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977/commits/72ba29367503fe46b6e4237bcbea4c94f6101bbe
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/swift/wrapper/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/wrapper/default.nix b/pkgs/development/compilers/swift/wrapper/default.nix
index f1c7198e0f3d..a7d16cc2471a 100644
--- a/pkgs/development/compilers/swift/wrapper/default.nix
+++ b/pkgs/development/compilers/swift/wrapper/default.nix
@@ -1,11 +1,10 @@
 { lib
 , stdenv
 , swift
-, wrapperParams ? swift._wrapperParams
 , useSwiftDriver ? true, swift-driver
 }:
 
-stdenv.mkDerivation (wrapperParams // {
+stdenv.mkDerivation (swift._wrapperParams // {
   pname = "swift-wrapper";
   inherit (swift) version meta;
 
