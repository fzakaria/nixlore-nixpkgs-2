From: "andreoss" <andreoss@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] terminus-font: make variants customisable
Date: Sat, 10 Sep 2022 01:04:47 +0000
Message-ID: <190593.patch.64e458d4db32@nixpkgs.nixlore.dev>
In-Reply-To: <190593@nixpkgs.nixlore.dev>
References: <190593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190593/commits/64e458d4db32c0fc4b46710fcfc831ebe849b60f
X-GitHub-Login: andreoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/terminus-font/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/terminus-font/default.nix b/pkgs/data/fonts/terminus-font/default.nix
index 9ccf0371f192..be1a7c66c1ce 100644
--- a/pkgs/data/fonts/terminus-font/default.nix
+++ b/pkgs/data/fonts/terminus-font/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchurl, python3
 , bdftopcf, mkfontscale
+, variants ? []
 }:
-
 stdenv.mkDerivation rec {
   pname = "terminus-font";
   version = "4.49.1";
@@ -19,8 +19,13 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   postPatch = ''
-    substituteInPlace Makefile --replace 'fc-cache' '#fc-cache'
-    substituteInPlace Makefile --replace 'gzip'     'gzip -n'
+    substituteInPlace Makefile \
+      --replace 'fc-cache' '#fc-cache' \
+      --replace 'gzip' 'gzip -n'
+    for variant in ${builtins.concatStringsSep " " (map (s: ''"${s}"'' ) variants)}
+    do
+      patch -p1 -i alt/"$variant".diff
+    done
   '';
 
   installTargets = [ "install" "install-otb" "fontdir" ];
