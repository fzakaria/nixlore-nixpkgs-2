From: "Gerg-L" <GregLeyda@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numlockx: Add meta.mainProgram and clean up
Date: Tue, 22 Aug 2023 03:00:04 +0000
Message-ID: <250657.patch.b9d877aa2682@nixpkgs.nixlore.dev>
In-Reply-To: <250657@nixpkgs.nixlore.dev>
References: <250657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250657/commits/b9d877aa268209ca3f1cfec5f06adf7601381411
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/numlockx/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/X11/numlockx/default.nix b/pkgs/tools/X11/numlockx/default.nix
index 5cd23a81f308e..32eb652d8b721 100644
--- a/pkgs/tools/X11/numlockx/default.nix
+++ b/pkgs/tools/X11/numlockx/default.nix
@@ -1,21 +1,22 @@
-{ lib, stdenv, fetchFromGitHub, libX11, libXext, autoconf }:
+{ lib, stdenv, fetchFromGitHub, autoconf, libX11, libXext }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   version = "1.2";
   pname = "numlockx";
 
   src = fetchFromGitHub {
     owner = "rg3";
-    repo = pname;
+    repo = "numlockx";
     rev = "9159fd3c5717c595dadfcb33b380a85c88406185";
-    sha256 = "1w49fayhwzn5rx0z1q2lrvm7z8jrd34lgb89p853a024bixc3cf2";
+    hash = "sha256-wrHBelxEADUKugmtR8loWaJ/6s5U4PBBz8V+Dr1yifA=";
   };
 
   buildInputs = [ libX11 libXext autoconf ];
 
-  meta = with lib; {
+  meta = {
     description = "Allows to start X with NumLock turned on";
-    license = licenses.mit;
-    platforms = platforms.all;
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    mainProgram = "numlockx";
   };
 }
