From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "gplates: fix failing build"
Date: Tue, 15 Nov 2022 23:29:13 +0000
Message-ID: <201412.patch.da3200b7b67a@nixpkgs.nixlore.dev>
In-Reply-To: <201412@nixpkgs.nixlore.dev>
References: <201412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201412/commits/da3200b7b67aa53f549123b279e61ece80f65ce4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 8a236e246ab1aceea6e5b181f0d566be6bb3a614.
---
 pkgs/applications/science/misc/gplates/default.nix | 6 ++----
 pkgs/top-level/all-packages.nix                    | 2 ++
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/misc/gplates/default.nix b/pkgs/applications/science/misc/gplates/default.nix
index 835c66c3251f..7cbf37fcaf8a 100644
--- a/pkgs/applications/science/misc/gplates/default.nix
+++ b/pkgs/applications/science/misc/gplates/default.nix
@@ -14,15 +14,13 @@
 , libGLU
 , mpfr
 , proj
-# build with Python 3.10 fails, because boost <= 1.78 can't find
-# pythons with double digits in minor versions, like X.YZ
-, python39
+, python3
 , qtxmlpatterns
 , qwt
 }:
 
 let
-  python = python39.withPackages (ps: with ps; [
+  python = python3.withPackages (ps: with ps; [
     numpy
   ]);
   boost' = boost.override {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 501816e95cf3..e26973346237 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36228,6 +36228,8 @@ with pkgs;
 
   gplates = libsForQt5.callPackage ../applications/science/misc/gplates {
     boost = boost175;
+    # build with Python 3.10 fails, because boost <= 1.78 can't find
+    # pythons with double digits in minor versions, like X.YZ
     python3 = python39;
   };
 
