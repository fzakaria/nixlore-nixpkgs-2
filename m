From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/50] out-of-tree: fix build on aarch64-darwin
Date: Wed, 02 Nov 2022 22:49:03 +0000
Message-ID: <199243.patch.d5d73cede258@nixpkgs.nixlore.dev>
In-Reply-To: <199243@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243/commits/d5d73cede25819ce5102fb593f1ec26130ce3289
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/out-of-tree/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/out-of-tree/default.nix b/pkgs/development/tools/out-of-tree/default.nix
index 597d680cc2bb..113b958f515b 100644
--- a/pkgs/development/tools/out-of-tree/default.nix
+++ b/pkgs/development/tools/out-of-tree/default.nix
@@ -1,10 +1,10 @@
-{ lib, buildGoModule, fetchgit, qemu, docker, which, makeWrapper }:
+{ lib, buildGoModule, fetchgit, qemu, docker, which, makeWrapper, updateGolangSysHook }:
 
 buildGoModule rec {
   pname = "out-of-tree";
   version = "1.4.0";
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeWrapper updateGolangSysHook ];
 
   src = fetchgit {
     rev = "refs/tags/v${version}";
@@ -12,7 +12,7 @@ buildGoModule rec {
     sha256 = "1rn824l3dzh3xjxsbzzj053qg1abhzjimc8l73r0n5qrl44k2qk2";
   };
 
-  vendorSha256 = "0kg5c4h7xnwfcfshrh5n76xv98wzr73kxzr8q65iphsjimbxcpy3";
+  vendorSha256 = "sha256-uUEx/4ea43Ri3i3tRh5IJBjIiKZmSOzVjuc/ixU7EDc=";
 
   doCheck = false;
 
