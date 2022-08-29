From: "riceicetea" <104317939+riceicetea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hunspell: 1.7.0 -> 1.7.1
Date: Mon, 29 Aug 2022 17:11:05 +0000
Message-ID: <188827.patch.d290e698fae4@nixpkgs.nixlore.dev>
In-Reply-To: <188827@nixpkgs.nixlore.dev>
References: <188827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188827/commits/d290e698fae41c2c6c713e4bf21a9780e94f0a39
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog:
https://github.com/hunspell/hunspell/releases/tag/v1.7.1

fixes CVE-2019-16707: https://nvd.nist.gov/vuln/detail/CVE-2019-16707
(this was previously patched in nixpkgs, now upstream fixed it)
---
 .../libraries/hunspell/default.nix            | 30 ++++++++++---------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/libraries/hunspell/default.nix b/pkgs/development/libraries/hunspell/default.nix
index 44f49adbd3a6..8e7b64bbb862 100644
--- a/pkgs/development/libraries/hunspell/default.nix
+++ b/pkgs/development/libraries/hunspell/default.nix
@@ -1,5 +1,12 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch, ncurses, readline, autoreconfHook }:
-
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  ncurses,
+  readline,
+  autoreconfHook,
+}:
 stdenv.mkDerivation rec {
   version = "1.7.0";
   pname = "hunspell";
@@ -11,18 +18,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-YSJztik0QTZFNR8k8Xu1hakyE16NziDavYVkEUCbtGM=";
   };
 
-  outputs = [ "bin" "dev" "out" "man" ];
+  outputs = ["bin" "dev" "out" "man"];
 
-  buildInputs = [ ncurses readline ];
-  nativeBuildInputs = [ autoreconfHook ];
+  buildInputs = [ncurses readline];
+  nativeBuildInputs = [autoreconfHook];
 
   patches = [
     ./0001-Make-hunspell-look-in-XDG_DATA_DIRS-for-dictionaries.patch
-    (fetchpatch {
-      name = "CVE-2019-16707.patch";
-      url = "https://github.com/hunspell/hunspell/commit/ac938e2ecb48ab4dd21298126c7921689d60571b.patch";
-      sha256 = "0bwfksz87iy7ikx3fb54zd5ww169qfm9kl076hsch3cs8p30s8az";
-    })
   ];
 
   postPatch = ''
@@ -31,9 +33,9 @@ stdenv.mkDerivation rec {
 
   autoreconfFlags = "-vfi";
 
-  configureFlags = [ "--with-ui" "--with-readline" ];
+  configureFlags = ["--with-ui" "--with-readline"];
 
-  hardeningDisable = [ "format" ];
+  hardeningDisable = ["format"];
 
   meta = with lib; {
     homepage = "http://hunspell.sourceforge.net";
@@ -59,7 +61,7 @@ stdenv.mkDerivation rec {
         * Delphi, Java (JNA, JNI), Perl, .NET, Python, Ruby ([1], [2]), UNO.
     '';
     platforms = platforms.all;
-    license = with licenses; [ gpl2 lgpl21 mpl11 ];
-    maintainers = with lib.maintainers; [ ];
+    license = with licenses; [gpl2 lgpl21 mpl11];
+    maintainers = with lib.maintainers; [];
   };
 }
