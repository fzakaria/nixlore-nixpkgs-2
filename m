From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestions from code review
Date: Tue, 28 Jul 2020 00:46:11 +0000
Message-ID: <94045.patch.8693d1923b76@nixpkgs.nixlore.dev>
In-Reply-To: <94045@nixpkgs.nixlore.dev>
References: <94045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94045/commits/8693d1923b760e918800eed645fac10e0391111f
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/datefudge/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/system/datefudge/default.nix b/pkgs/tools/system/datefudge/default.nix
index 5368f3d2f24a..4e04f828b34b 100644
--- a/pkgs/tools/system/datefudge/default.nix
+++ b/pkgs/tools/system/datefudge/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchgit, fetchpatch, makeWrapper, coreutils ? null }:
+{ stdenv, lib, fetchgit, fetchpatch, makeWrapper, coreutils }:
 
 stdenv.mkDerivation rec {
   pname = "datefudge";
@@ -9,7 +9,9 @@ stdenv.mkDerivation rec {
     rev = "debian/${version}";
     sha256 = "1nh433yx4y4djp0bs6aawqbwk7miq7fsbs9wpjlyh2k9dvil2lrm";
   };
-  nativeBuildInputs = lib.optional (coreutils != null) makeWrapper;
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [ coreutils ];
 
   postPatch = ''
     substituteInPlace Makefile \
@@ -23,7 +25,6 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     chmod +x $out/lib/datefudge/datefudge.so
-  '' + lib.optionalString (coreutils != null) ''
     wrapProgram $out/bin/datefudge --prefix PATH : ${coreutils}/bin
   '';
 
