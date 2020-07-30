From: "Kovacsics Robert" <rmk35@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] spacenav: Fix compilation of tools/inputmethods/spacenav/*
Date: Thu, 30 Jul 2020 13:27:23 +0000
Message-ID: <94234.patch.f5f02fc80e63@nixpkgs.nixlore.dev>
In-Reply-To: <94234@nixpkgs.nixlore.dev>
References: <94234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94234/commits/f5f02fc80e636bc62dcc10a5e2c948b6fb4f7026
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/spacenav/libspnav.nix  | 10 ++++++----
 pkgs/tools/inputmethods/spacenav/spacenavd.nix | 10 +++++++---
 pkgs/tools/inputmethods/spacenav/spnavcfg.nix  | 13 +++++++++----
 3 files changed, 22 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/inputmethods/spacenav/libspnav.nix b/pkgs/tools/inputmethods/spacenav/libspnav.nix
index bc8411eec971..2d7401124476 100644
--- a/pkgs/tools/inputmethods/spacenav/libspnav.nix
+++ b/pkgs/tools/inputmethods/spacenav/libspnav.nix
@@ -1,14 +1,16 @@
-{ stdenv, fetchurl, xorg }:
+{ stdenv
+, fetchFromGitHub
+, xorg
+}:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "libspnav";
   version = "0.2.3";
   src = fetchFromGitHub {
     owner = "FreeSpacenav";
     repo = pname;
     rev = "v${version}";
-    sha256 = "xxx";
+    sha256 = "15i615i4mr3fxr8x05zpbvcx5sqr6ksircz7v66bkvkvjj7y059x";
   };
   buildInputs = [ xorg.libX11 ];
 }
-
diff --git a/pkgs/tools/inputmethods/spacenav/spacenavd.nix b/pkgs/tools/inputmethods/spacenav/spacenavd.nix
index 941670a8a24a..13981f3b6006 100644
--- a/pkgs/tools/inputmethods/spacenav/spacenavd.nix
+++ b/pkgs/tools/inputmethods/spacenav/spacenavd.nix
@@ -1,13 +1,17 @@
-{ stdenv, fetchurl, xorg }:
+{ stdenv
+, fetchFromGitHub
+, xorg 
+}:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "spacenavd";
   version = "0.7.1";
   src = fetchFromGitHub {
     owner = "FreeSpacenav";
     repo = pname;
     rev = "v${version}";
-    sha256 = "xxx";
+    sha256 = "1k7jrm0xp6zmf7j72nnbqb54vs7qj08arx4xa0v99ra2369q88ii";
+  };
   buildInputs = [ xorg.libX11 ];
 }
 
diff --git a/pkgs/tools/inputmethods/spacenav/spnavcfg.nix b/pkgs/tools/inputmethods/spacenav/spnavcfg.nix
index 3a0606a1e28a..98f052b8f305 100644
--- a/pkgs/tools/inputmethods/spacenav/spnavcfg.nix
+++ b/pkgs/tools/inputmethods/spacenav/spnavcfg.nix
@@ -1,16 +1,21 @@
-{ stdenv, fetchurl, xorg, pkg-config, gtk2 }:
+{ stdenv
+, fetchFromGitHub
+, xorg
+, pkg-config
+, gtk2
+}:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "spnavcfg";
   version = "0.3";
   src = fetchFromGitHub {
     owner = "FreeSpacenav";
     repo = pname;
     rev = "v${version}";
-    sha256 = "xxx";
+    sha256 = "1ixwxg4qhmx60ik2d0dslkpdl7zmnk2lj08l3srsn8g8fv2rk7pv";
+  };
   buildInputs = [ xorg.libX11 pkg-config gtk2 ];
   preConfigure = ''
     substituteInPlace Makefile.in --replace 4775 0775
   '';
 }
-
