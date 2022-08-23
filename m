From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] plfit: 0.9.3 -> 0.9.4
Date: Tue, 23 Aug 2022 12:43:25 +0000
Message-ID: <188019.patch.42bffa717140@nixpkgs.nixlore.dev>
In-Reply-To: <188019@nixpkgs.nixlore.dev>
References: <188019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188019/commits/42bffa7171408e947aaec609851532a221c870af
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ntamas/plfit/blob/0.9.4/CHANGELOG.md
---
 pkgs/tools/misc/plfit/default.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/misc/plfit/default.nix b/pkgs/tools/misc/plfit/default.nix
index d1613af76e90..60d08e69d457 100644
--- a/pkgs/tools/misc/plfit/default.nix
+++ b/pkgs/tools/misc/plfit/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, fetchpatch
 , cmake
 , python ? null
 , swig
@@ -10,24 +9,15 @@
 
 stdenv.mkDerivation rec {
   pname = "plfit";
-  version = "0.9.3";
+  version = "0.9.4";
 
   src = fetchFromGitHub {
     owner = "ntamas";
     repo = "plfit";
     rev = version;
-    hash = "sha256-y4n6AlGtuuUuA+33oF7lGOYuKSqea4GMSJlv9PaSpQ8=";
+    hash = "sha256-hnmP/56P2anR0S8zQyQqN1lbge5GgK+P8Lx8bRkwSxA=";
   };
 
-  patches = [
-    # https://github.com/ntamas/plfit/pull/41
-    (fetchpatch {
-      name = "use-cmake-install-full-dir.patch";
-      url = "https://github.com/ntamas/plfit/commit/d0e77c80e6e899298240e6be465cf580603f6ee2.patch";
-      hash = "sha256-wi3qCp6ZQtrKuM7XDA6xCXunCiqsyhnkxmg2eSmxjYM=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
   ] ++ lib.optionals (!isNull python) [
@@ -48,6 +38,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Fitting power-law distributions to empirical data";
     homepage = "https://github.com/ntamas/plfit";
+    changelog = "https://github.com/ntamas/plfit/blob/${src.rev}/CHANGELOG.md";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ dotlambda ];
   };
