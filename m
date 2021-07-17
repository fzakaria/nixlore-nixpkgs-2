From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eureka-editor: fix version handling
Date: Sat, 17 Jul 2021 17:41:43 +0000
Message-ID: <130468.patch.79837c2a8e56@nixpkgs.nixlore.dev>
In-Reply-To: <130468@nixpkgs.nixlore.dev>
References: <130468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130468/commits/79837c2a8e56c9ce1157d36eea520f11b9d8d321
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/eureka-editor/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/eureka-editor/default.nix b/pkgs/applications/misc/eureka-editor/default.nix
index 1fa5d84a4bad..8828b6e38e18 100644
--- a/pkgs/applications/misc/eureka-editor/default.nix
+++ b/pkgs/applications/misc/eureka-editor/default.nix
@@ -3,10 +3,9 @@
 stdenv.mkDerivation rec {
   pname = "eureka-editor";
   version = "1.27b";
-  majorVersion = "1.27";
 
   src = fetchzip {
-    url = "mirror://sourceforge/eureka-editor/Eureka/${majorVersion}/eureka-${version}-source.tar.gz";
+    url = "mirror://sourceforge/eureka-editor/Eureka/${lib.versions.majorMinor version}/eureka-${version}-source.tar.gz";
     sha256 = "075w7xxsgbgh6dhndc1pfxb2h1s5fhsw28yl1c025gmx9bb4v3bf";
   };
 
@@ -14,7 +13,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  preBuild = ''
+  postPatch = ''
     substituteInPlace src/main.cc --replace /usr/local $out
     substituteInPlace Makefile    --replace /usr/local $out
   '';
@@ -31,7 +30,7 @@ stdenv.mkDerivation rec {
     description = "A map editor for the classic DOOM games, and a few related games such as Heretic and Hexen";
     license = licenses.gpl2Plus;
     platforms = platforms.all;
-    broken = stdenv.isDarwin;
+    badPlatforms = platforms.darwin;
     maintainers = with maintainers; [ neonfuz ];
   };
 }
