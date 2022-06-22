From: "Hernan Rajchert" <hrajchert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veriT: Fix build on macos
Date: Wed, 22 Jun 2022 20:53:08 +0000
Message-ID: <178636.patch.44e23e4c207f@nixpkgs.nixlore.dev>
In-Reply-To: <178636@nixpkgs.nixlore.dev>
References: <178636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178636/commits/44e23e4c207fc81593ddacf00dd55efd28e2b3f1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ef22f5fd93c754d433e1bdc5c9dba5c8b211d465)
---
 pkgs/applications/science/logic/verit/default.nix | 1 -
 pkgs/top-level/all-packages.nix                   | 4 +++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/logic/verit/default.nix b/pkgs/applications/science/logic/verit/default.nix
index 8c9bb7f2005a..6c0d1061dcab 100644
--- a/pkgs/applications/science/logic/verit/default.nix
+++ b/pkgs/applications/science/logic/verit/default.nix
@@ -22,7 +22,6 @@ stdenv.mkDerivation {
   '';
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "An open, trustable and efficient SMT-solver";
     homepage = "https://verit.loria.fr/";
     license = licenses.bsd3;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2559b5949f0d..7e8419aaa8cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33416,7 +33416,9 @@ with pkgs;
 
   verifast = callPackage ../applications/science/logic/verifast {};
 
-  veriT = callPackage ../applications/science/logic/verit {};
+  veriT = callPackage ../applications/science/logic/verit {
+    stdenv = gccStdenv;
+  };
 
   why3 = callPackage ../applications/science/logic/why3 { };
 
