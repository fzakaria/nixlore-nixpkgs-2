From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] atftp: 0.7.5 -> 0.8.0
Date: Sun, 08 Jan 2023 17:29:42 +0000
Message-ID: <209726.patch.cdd030f65ff2@nixpkgs.nixlore.dev>
In-Reply-To: <209726@nixpkgs.nixlore.dev>
References: <209726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209726/commits/cdd030f65ff21973f5177ed4ed34f998c1ed55d3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://sourceforge.net/p/atftp/code/ci/v0.8.0/tree/Changelog
---
 pkgs/tools/networking/atftp/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/atftp/default.nix b/pkgs/tools/networking/atftp/default.nix
index 30da8a699450..bab2ecbe619b 100644
--- a/pkgs/tools/networking/atftp/default.nix
+++ b/pkgs/tools/networking/atftp/default.nix
@@ -1,9 +1,11 @@
 { lib
 , stdenv
+, autoreconfHook
 , fetchurl
 , gcc
 , makeWrapper
-, pcre
+, pcre2
+, perl
 , ps
 , readline
 , tcp_wrappers
@@ -11,11 +13,11 @@
 
 stdenv.mkDerivation rec {
   pname = "atftp";
-  version = "0.7.5";
+  version = "0.8.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/atftp/${pname}-${version}.tar.gz";
-    sha256 = "12h3sgkd25j4nfagil2jqyj1n8yxvaawj0cf01742642n57pmj4k";
+    hash = "sha256-3yqgicdnD56rQOVZjl0stqWC3FGCkm6lC01pDk438xY=";
   };
 
   # fix test script
@@ -24,17 +26,19 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [
+    autoreconfHook
     makeWrapper
   ];
 
   buildInputs = [
     gcc
-    pcre
+    pcre2
     readline
     tcp_wrappers
   ];
 
   checkInputs = [
+    perl
     ps
   ];
 
