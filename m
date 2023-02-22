From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] brewtarget: switch to use stdenv.mkDerivation
Date: Wed, 22 Feb 2023 09:05:47 +0000
Message-ID: <217648.patch.2c9be9558273@nixpkgs.nixlore.dev>
In-Reply-To: <217648@nixpkgs.nixlore.dev>
References: <217648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217648/commits/2c9be9558273d5520660bedd546dedbc1f0f64ec
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/brewtarget/default.nix | 16 +++++++---------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/misc/brewtarget/default.nix b/pkgs/applications/misc/brewtarget/default.nix
index c955e4b2b49a..5e426c3f726c 100644
--- a/pkgs/applications/misc/brewtarget/default.nix
+++ b/pkgs/applications/misc/brewtarget/default.nix
@@ -1,18 +1,15 @@
 { lib
-, mkDerivation
+, stdenv
 , fetchFromGitHub
 , bash
 , boost
 , cmake
-, qtbase
-, qttools
-, qtmultimedia
-, qtsvg
+, qt5
 , xalanc
 , xercesc
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "brewtarget";
   version = "3.0.6";
 
@@ -20,11 +17,12 @@ mkDerivation rec {
     owner = "Brewtarget";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-qgwzRjRVEk8hM1CmkoWrJT285RQnk5zq16dfSijai1Q=";
+    hash = "sha256-qgwzRjRVEk8hM1CmkoWrJT285RQnk5zq16dfSijai1Q=";
   };
 
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ boost qtbase qttools qtmultimedia qtsvg xalanc xercesc ];
+  nativeBuildInputs = [ cmake qt5.wrapQtAppsHook ];
+  buildInputs = [ boost xalanc xercesc ] ++
+    (with qt5; [ qtbase qttools qtmultimedia qtsvg xalanc xercesc ]);
 
   preConfigure = ''
     chmod +x configure
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab2a07cf481e..618e08266833 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2958,7 +2958,7 @@ with pkgs;
 
   brakeman = callPackage ../development/tools/analysis/brakeman { };
 
-  brewtarget = libsForQt5.callPackage ../applications/misc/brewtarget { } ;
+  brewtarget = callPackage ../applications/misc/brewtarget { } ;
 
   bootspec = callPackage ../tools/misc/bootspec { };
 
