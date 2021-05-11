From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.applet-window-buttons: 0.8.1 -> 0.9.0
Date: Tue, 11 May 2021 17:36:05 +0000
Message-ID: <122611.patch.713a45107754@nixpkgs.nixlore.dev>
In-Reply-To: <122611@nixpkgs.nixlore.dev>
References: <122611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122611/commits/713a45107754717ef3c22857589c4945ef9f9aa9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/psifidotos/applet-window-buttons/releases/tag/0.9.0
---
 .../libraries/applet-window-buttons/default.nix     | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/applet-window-buttons/default.nix b/pkgs/development/libraries/applet-window-buttons/default.nix
index 9ff9d6fdf235..d1d20ef0e489 100644
--- a/pkgs/development/libraries/applet-window-buttons/default.nix
+++ b/pkgs/development/libraries/applet-window-buttons/default.nix
@@ -1,7 +1,6 @@
 { lib
 , mkDerivation
 , fetchFromGitHub
-, fetchpatch
 , cmake
 , extra-cmake-modules
 , kcoreaddons
@@ -12,23 +11,15 @@
 
 mkDerivation rec {
   pname = "applet-window-buttons";
-  version = "0.8.1";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "psifidotos";
     repo = "applet-window-buttons";
     rev = version;
-    sha256 = "0r1h4kbdv6pxj15w4n1w50g8zsl0jrc4808dyfygzwf87mghziyz";
+    sha256 = "sha256-ikgUE8GaiTpNjwrz7SbNQ3+b8KiigDgMREQ7J2b+EEs=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "fix-compilation-error-with-plasma-5.21.patch";
-      url = "https://github.com/psifidotos/applet-window-buttons/commit/dc5ed862fa3cb943f9c0d561c864ff461156a19e.patch";
-      sha256 = "17bdkkmy7k402viynj2bpw281qzsn0f1w8gf98gq65wkm4sf4j6k";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
