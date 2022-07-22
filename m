From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] Revert "gplates: fix failing build"
Date: Fri, 22 Jul 2022 22:55:33 +0000
Message-ID: <182516.patch.28f367286027@nixpkgs.nixlore.dev>
In-Reply-To: <182516@nixpkgs.nixlore.dev>
References: <182516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182516/commits/28f36728602763cced4feb006ab707ec41e5ae31
X-GitHub-Login: rtimush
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
index 46d83b70e905..e79424b0e308 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36227,6 +36227,8 @@ with pkgs;
 
   gplates = libsForQt5.callPackage ../applications/science/misc/gplates {
     boost = boost175;
+    # build with Python 3.10 fails, because boost <= 1.78 can't find
+    # pythons with double digits in minor versions, like X.YZ
     python3 = python39;
   };
 
