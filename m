From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edit: 20180228 -> unstable-2021-04-05
Date: Sat, 22 Jul 2023 01:05:16 +0000
Message-ID: <244745.patch.81a7c5a94d27@nixpkgs.nixlore.dev>
In-Reply-To: <244745@nixpkgs.nixlore.dev>
References: <244745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244745/commits/81a7c5a94d271d1e0e7269c5f9cd5b8c12e70995
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/edit/default.nix | 39 ++++++++++++++--------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/editors/edit/default.nix b/pkgs/applications/editors/edit/default.nix
index 7ef81a4ebc04..6ea90b0b8a81 100644
--- a/pkgs/applications/editors/edit/default.nix
+++ b/pkgs/applications/editors/edit/default.nix
@@ -1,40 +1,53 @@
-{ lib, stdenv, fetchgit, unzip, pkg-config, ncurses, libX11, libXft, cwebbin }:
+{ lib
+, stdenv
+, fetchgit
+, cwebbin
+, libX11
+, libXft
+, ncurses
+, pkg-config
+, unzip
+}:
 
 stdenv.mkDerivation {
-  pname = "edit-nightly";
-  version = "20180228";
+  pname = "edit";
+  version = "unstable-2021-04-05";
 
   src = fetchgit {
     url = "git://c9x.me/ed.git";
-    rev = "77d96145b163d79186c722a7ffccfff57601157c";
-    sha256 = "0rsmp7ydmrq3xx5q19566is9a2v2w5yfsphivfc7j4ljp32jlyyy";
+    rev = "bc24e3d4f716b0afacef559f952c40f0be5a1c58";
+    hash = "sha256-DzQ+3B96+UzQqL3lhn0DfYmZy2LOANtibj1e1iVR+Jo=";
   };
 
   nativeBuildInputs = [
-    unzip
-    pkg-config
     cwebbin
+    pkg-config
+    unzip
   ];
 
   buildInputs = [
-    ncurses
     libX11
     libXft
+    ncurses
   ];
 
   preBuild = ''
-    ctangle *.w
+    ctangle vicmd.w
   '';
 
   installPhase = ''
+    runHook preInstall
+
     install -Dm755 obj/edit -t $out/bin
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "A relaxing mix of Vi and ACME";
     homepage = "https://c9x.me/edit";
-    license = licenses.publicDomain;
-    maintainers = [ maintainers.vrthra ];
-    platforms = platforms.all;
+    license = lib.licenses.publicDomain;
+    maintainers = with lib.maintainers; [ AndersonTorres vrthra ];
+    platforms = lib.platforms.unix;
   };
 }
