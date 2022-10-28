From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] isabelle: Allow to use development version of HOL
Date: Fri, 28 Oct 2022 09:02:56 +0000
Message-ID: <198234.patch.3ee8937061fc@nixpkgs.nixlore.dev>
In-Reply-To: <198234@nixpkgs.nixlore.dev>
References: <198234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198234/commits/3ee8937061fc313d8af5cf2ff77137daf616a3b3
X-GitHub-Login: astrobeastie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/isabelle/default.nix             | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
index 4b1c1def2ee1..5f9dcede8bbe 100644
--- a/pkgs/applications/science/logic/isabelle/default.nix
+++ b/pkgs/applications/science/logic/isabelle/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, coreutils, nettools, java, scala_3, polyml, z3, veriT, vampire, eprover-ho, naproche, rlwrap, perl, makeDesktopItem, isabelle-components, isabelle, symlinkJoin, fetchhg }:
+{ lib, stdenv, fetchurl, coreutils, nettools, java, scala_3, polyml, z3, veriT, vampire, eprover-ho, naproche, rlwrap, perl, makeDesktopItem, isabelle-components, isabelle, symlinkJoin, fetchhg, srcRev ? null, srcSha256 ? null, srcUrl ? "https://isabelle.sketis.net/repos/isabelle" }:
 # nettools needed for hostname
 
 let
@@ -27,6 +27,12 @@ let
       cp libsha1.so $out/lib/
     '';
   };
+  hgSrc = if srcRev != null then
+    fetchhg {
+      url = srcUrl;
+      rev = srcRev;
+      sha256 = srcSha256;
+    } else null;
 in stdenv.mkDerivation rec {
   pname = "isabelle";
   version = "2022";
@@ -57,6 +63,12 @@ in stdenv.mkDerivation rec {
     sourceRoot=${dirname}
   '' else null;
 
+  prePatch = if hgSrc == null then null else ''
+    rm -r src
+    cp -r ${hgSrc}/src ./
+    chmod -R +w ./src
+  '';
+
   postPatch = ''
     patchShebangs .
 
