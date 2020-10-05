From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] ape: don't inherit lexicon from pkgs scope
Date: Mon, 05 Oct 2020 20:32:59 +0000
Message-ID: <99659.patch.2b44c1c0e631@nixpkgs.nixlore.dev>
In-Reply-To: <99659@nixpkgs.nixlore.dev>
References: <99659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99659/commits/2b44c1c0e631bfbdd2bdf23732d1ff53f193e327
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ape/apeclex.nix | 2 +-
 pkgs/applications/misc/ape/default.nix | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/ape/apeclex.nix b/pkgs/applications/misc/ape/apeclex.nix
index 710ddfec9942..8accc06fac26 100644
--- a/pkgs/applications/misc/ape/apeclex.nix
+++ b/pkgs/applications/misc/ape/apeclex.nix
@@ -2,7 +2,7 @@
 
 callPackage ./. {
   pname = "ape-clex";
-  lexicon = "${attemptoClex}/clex_lexicon.pl";
+  lexiconPath = "${attemptoClex}/clex_lexicon.pl";
   description = "Parser for Attempto Controlled English (ACE) with a large lexicon (~100,000 entries)";
   license = with stdenv.lib; [ licenses.lgpl3 licenses.gpl3 ];
 }
diff --git a/pkgs/applications/misc/ape/default.nix b/pkgs/applications/misc/ape/default.nix
index 0d8ebccb3d02..dda6c812c8d8 100644
--- a/pkgs/applications/misc/ape/default.nix
+++ b/pkgs/applications/misc/ape/default.nix
@@ -1,10 +1,10 @@
 { stdenv, swiProlog, makeWrapper,
   fetchFromGitHub,
-  lexicon ? "prolog/lexicon/clex_lexicon.pl",
+  lexiconPath ? "prolog/lexicon/clex_lexicon.pl",
   pname ? "ape",
   description ? "Parser for Attempto Controlled English (ACE)",
   license ? with stdenv.lib; licenses.lgpl3
-  }:
+}:
 
 stdenv.mkDerivation rec {
   inherit pname;
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   patchPhase = ''
     # We move the file first to avoid "same file" error in the default case
-    cp ${lexicon} new_lexicon.pl
+    cp ${lexiconPath} new_lexicon.pl
     rm prolog/lexicon/clex_lexicon.pl
     cp new_lexicon.pl prolog/lexicon/clex_lexicon.pl
   '';
