From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] veryfasttree: fix build on darwin
Date: Sun, 02 Jul 2023 15:59:59 +0000
Message-ID: <241136.patch.82d4f6b43ddc@nixpkgs.nixlore.dev>
In-Reply-To: <241136@nixpkgs.nixlore.dev>
References: <241136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241136/commits/82d4f6b43ddc9868a6f512d8cf71bf144dd0e11c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/veryfasttree/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/veryfasttree/default.nix b/pkgs/applications/science/biology/veryfasttree/default.nix
index 821fbde9eb83..a5d54edce524 100644
--- a/pkgs/applications/science/biology/veryfasttree/default.nix
+++ b/pkgs/applications/science/biology/veryfasttree/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cmake }:
+{ lib, stdenv, fetchFromGitHub, cmake, llvmPackages}:
 
 stdenv.mkDerivation rec {
   pname   = "veryfasttree";
@@ -12,6 +12,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ cmake ];
+  buildInputs = lib.optional stdenv.cc.isClang llvmPackages.openmp;
 
   installPhase = ''
     install -m755 -D VeryFastTree $out/bin/VeryFastTree
@@ -22,5 +23,6 @@ stdenv.mkDerivation rec {
     license     = licenses.gpl3Plus;
     homepage    = "https://github.com/citiususc/veryfasttree";
     maintainers = with maintainers; [ thyol ];
+    platforms   = platforms.all;
   };
 }
