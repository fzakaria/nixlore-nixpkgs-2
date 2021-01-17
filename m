From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] pkgs/shells: pkgconfig -> pkg-config
Date: Sun, 17 Jan 2021 02:06:09 +0000
Message-ID: <109595.patch.813d1433ff31@nixpkgs.nixlore.dev>
In-Reply-To: <109595@nixpkgs.nixlore.dev>
References: <109595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109595/commits/813d1433ff311566662245d80d0dbcb8c499ab7b
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/dgsh/default.nix | 4 ++--
 pkgs/shells/jush/default.nix | 4 ++--
 pkgs/shells/mrsh/default.nix | 4 ++--
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/shells/dgsh/default.nix b/pkgs/shells/dgsh/default.nix
index 28e5b15b3e76..7a6ae67c3ae8 100644
--- a/pkgs/shells/dgsh/default.nix
+++ b/pkgs/shells/dgsh/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, autoconf, automake, pkgconfig,
+{ lib, stdenv, fetchFromGitHub, autoconf, automake, pkg-config,
   libtool, check, bison, git, gperf,
   perl, texinfo, help2man, gettext, ncurses
 }:
@@ -17,7 +17,7 @@ stdenv.mkDerivation {
 
   patches = [ ./glibc-2.26.patch ];
 
-  nativeBuildInputs = [ autoconf automake pkgconfig libtool check
+  nativeBuildInputs = [ autoconf automake pkg-config libtool check
     bison git gettext gperf perl texinfo help2man ncurses
   ];
 
diff --git a/pkgs/shells/jush/default.nix b/pkgs/shells/jush/default.nix
index f6d07814ce12..12cd6c935c05 100644
--- a/pkgs/shells/jush/default.nix
+++ b/pkgs/shells/jush/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, editline }:
+{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config, editline }:
 
 stdenv.mkDerivation rec {
   pname = "jush";
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "1azvghrh31gawd798a254ml4id642qvbva64zzg30pjszh1087n8";
   };
 
-  nativeBuildInputs = [ autoreconfHook pkgconfig ];
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
 
   buildInputs = [ editline ];
 
diff --git a/pkgs/shells/mrsh/default.nix b/pkgs/shells/mrsh/default.nix
index c457b72953b4..8efebb8f321d 100644
--- a/pkgs/shells/mrsh/default.nix
+++ b/pkgs/shells/mrsh/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, meson, ninja, pkgconfig, readline }:
+{ lib, stdenv, fetchFromGitHub, meson, ninja, pkg-config, readline }:
 
 stdenv.mkDerivation rec {
   pname   = "mrsh";
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "08gak5261d4sd6b2w2kscmdwa4gwcp5drgfyb3swyrj9cl0nlcbn";
   };
 
-  nativeBuildInputs = [ meson ninja pkgconfig ];
+  nativeBuildInputs = [ meson ninja pkg-config ];
   buildInputs = [ readline ];
 
   doCheck = true;
