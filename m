From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texinfo: fix reference to build platform gawk
Date: Sun, 06 Aug 2023 23:33:50 +0000
Message-ID: <247604.patch.47339732ab64@nixpkgs.nixlore.dev>
In-Reply-To: <247604@nixpkgs.nixlore.dev>
References: <247604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247604/commits/47339732ab64925c87835b7e94b55ac3bb9f905e
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

texinfo 6.8 added custom code to search for awk specifically for texindex [1],
which picks up build platform awk from PATH. Therefore, we need to override
this check using the TI_AWK variable. This variable is only used since 6.8, but
should be harmless in older versions.

[1] https://git.savannah.gnu.org/cgit/texinfo.git/commit/?id=5b1bcb8a80c040f66d5788ae7f8dff51f2297a8d
---
 pkgs/development/tools/misc/texinfo/common.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
index 364f9b148d8c..e325dfd45a1f 100644
--- a/pkgs/development/tools/misc/texinfo/common.nix
+++ b/pkgs/development/tools/misc/texinfo/common.nix
@@ -1,7 +1,7 @@
 { version, sha256, patches ? [] }:
 
 { lib, stdenv, buildPackages, fetchurl, perl, xz, libintl, bash
-, gnulib
+, gnulib, gawk
 
 # we are a dependency of gcc, this simplifies bootstraping
 , interactive ? false, ncurses, procps
@@ -55,9 +55,13 @@ stdenv.mkDerivation {
     ++ optional interactive ncurses;
 
   configureFlags = [ "PERL=${buildPackages.perl}/bin/perl" ]
-    # Perl XS modules are difficult to cross-compile and texinfo has pure Perl
-    # fallbacks.
-    ++ optional crossBuildTools "--enable-perl-xs=no"
+    ++ optionals crossBuildTools [
+      # Prevent texindex from using build platform awk from PATH
+      "TI_AWK=${gawk}/bin/awk"
+      # Perl XS modules are difficult to cross-compile and texinfo has pure Perl
+      # fallbacks.
+      "--enable-perl-xs=no"
+    ]
     ++ lib.optional stdenv.isSunOS "AWK=${gawk}/bin/awk";
 
   installFlags = [ "TEXMF=$(out)/texmf-dist" ];
