From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fltrator: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:33:16 +0000
Message-ID: <601785.patch.c2745ced0c1d@nixpkgs.nixlore.dev>
In-Reply-To: <601785@nixpkgs.nixlore.dev>
References: <601785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601785/commits/c2745ced0c1d40017dec6bf1582d62fcb44cd284
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fltrator/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fl/fltrator/package.nix b/pkgs/by-name/fl/fltrator/package.nix
index 2550702f516c..210ee77c3078 100644
--- a/pkgs/by-name/fl/fltrator/package.nix
+++ b/pkgs/by-name/fl/fltrator/package.nix
@@ -17,6 +17,9 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "125aqq1sfrm0c9cm6gyylwdmc8xrb0rjf563xvw7q28sdbl6ayp7";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     fltk-minimal
     libjpeg
@@ -26,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
     which
   ];
 
+  configureFlags = [ "--with-fltk-dir=${lib.getDev fltk-minimal}/bin" ];
+
   postPatch = ''
     substituteInPlace src/fltrator.cxx\
       --replace 'home += "fltrator/"' "home = \"$out/fltrator/\""
