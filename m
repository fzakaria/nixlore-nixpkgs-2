From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] ghostscript: add patch for CVE-2023-28879
Date: Tue, 25 Apr 2023 17:49:16 +0000
Message-ID: <228168.patch.4402598a94d7@nixpkgs.nixlore.dev>
In-Reply-To: <228168@nixpkgs.nixlore.dev>
References: <228168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228168/commits/4402598a94d7f375aafb536533c3ef2caa9581fb
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/ghostscript/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
index 922941c55e8d..c717302360f9 100644
--- a/pkgs/misc/ghostscript/default.nix
+++ b/pkgs/misc/ghostscript/default.nix
@@ -3,6 +3,7 @@
 , libiconv, ijs, lcms2, callPackage, bash, buildPackages, openjpeg
 , cupsSupport ? config.ghostscript.cups or (!stdenv.isDarwin), cups
 , x11Support ? cupsSupport, xorg # with CUPS, X11 only adds very little
+, fetchpatch
 }:
 
 let
@@ -40,6 +41,11 @@ stdenv.mkDerivation rec {
   patches = [
     ./urw-font-files.patch
     ./doc-no-ref.diff
+    (fetchpatch {
+      name = "CVE-2023-28879.patch";
+      url = "https://git.ghostscript.com/?p=ghostpdl.git;a=patch;h=37ed5022cecd584de868933b5b60da2e995b3179";
+      sha256 = "sha256-nJtFpvlKDj80qZ/XLtcXc5iznVvgpV9DhNiMaUkZKhY=";
+    })
   ];
 
   outputs = [ "out" "man" "doc" ];
