From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] brewtarget: 2.3.1 -> 3.0.6
Date: Wed, 22 Feb 2023 09:05:46 +0000
Message-ID: <217648.patch.8d864a397747@nixpkgs.nixlore.dev>
In-Reply-To: <217648@nixpkgs.nixlore.dev>
References: <217648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217648/commits/8d864a39774704c21e6a6d7473fadcef3a3832fa
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop insecure qtwebkit
---
 pkgs/applications/misc/brewtarget/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/brewtarget/default.nix b/pkgs/applications/misc/brewtarget/default.nix
index 118245034500..c955e4b2b49a 100644
--- a/pkgs/applications/misc/brewtarget/default.nix
+++ b/pkgs/applications/misc/brewtarget/default.nix
@@ -2,27 +2,29 @@
 , mkDerivation
 , fetchFromGitHub
 , bash
+, boost
 , cmake
 , qtbase
 , qttools
 , qtmultimedia
-, qtwebkit
 , qtsvg
+, xalanc
+, xercesc
 }:
 
 mkDerivation rec {
   pname = "brewtarget";
-  version = "2.3.1";
+  version = "3.0.6";
 
   src = fetchFromGitHub {
     owner = "Brewtarget";
     repo = pname;
     rev = "v${version}";
-    sha256 = "14xmm6f8xmvypagx4qdw8q9llzmyi9zzfhnzh4kbbflhjbcr7isz";
+    sha256 = "sha256-qgwzRjRVEk8hM1CmkoWrJT285RQnk5zq16dfSijai1Q=";
   };
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ qtbase qttools qtmultimedia qtwebkit qtsvg ];
+  buildInputs = [ boost qtbase qttools qtmultimedia qtsvg xalanc xercesc ];
 
   preConfigure = ''
     chmod +x configure
