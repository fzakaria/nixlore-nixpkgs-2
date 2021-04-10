From: "Moritz Heidkamp" <moritz@twoticketsplease.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] egg2nix: update to latest chicken-5 commit
Date: Sat, 10 Apr 2021 21:50:04 +0000
Message-ID: <119085.patch.845e8d4ac648@nixpkgs.nixlore.dev>
In-Reply-To: <119085@nixpkgs.nixlore.dev>
References: <119085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119085/commits/845e8d4ac6482f3b4db77f02d24a4a728216c5cf
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the rev passed to fetchFromGitHub pointed to a branch, the
latest version wasn't picked up. This adds support for generating Nix
expressions directly from CHICKEN 5 .egg files.
---
 pkgs/development/compilers/chicken/5/egg2nix.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/chicken/5/egg2nix.nix b/pkgs/development/compilers/chicken/5/egg2nix.nix
index 0c18b8db2ded..1b4431f80271 100644
--- a/pkgs/development/compilers/chicken/5/egg2nix.nix
+++ b/pkgs/development/compilers/chicken/5/egg2nix.nix
@@ -10,8 +10,9 @@ eggDerivation {
   src = fetchFromGitHub {
     owner = "corngood";
     repo = "egg2nix";
-    rev = "chicken-5";
-    sha256 = "1vfnhbcnyakywgjafhs0k5kpsdnrinzvdjxpz3fkwas1jsvxq3d1";
+    # from the chicken-5 branch
+    rev = "26039936505a301ad3d467c6aa54300cc400993b";
+    sha256 = "0mykaj1c3hccilm2vkb2qss1d8xib5mcksam0wsmmq2c2pm4mvii";
   };
 
   name = "egg2nix-${version}";
