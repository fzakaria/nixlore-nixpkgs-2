From: "Masanori Ogino" <167209+omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] maxima: 5.42.2 -> 5.44.0
Date: Tue, 27 Oct 2020 20:58:33 +0000
Message-ID: <101876.patch.0f0ef60406cd@nixpkgs.nixlore.dev>
In-Reply-To: <101876@nixpkgs.nixlore.dev>
References: <101876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101876/commits/0f0ef60406cd7aa65815c1ffffda8e0a1852fcd3
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now `maxima-ecl` compiles with the default `ecl` package instead of
`ecl_16_1_2`.

Reference:
https://sourceforge.net/p/maxima/code/ci/master/tree/ChangeLog-5.44.md

Signed-off-by: Masanori Ogino <167209+omasanori@users.noreply.github.com>
---
 .../science/math/maxima/default.nix           | 33 ++++++++++++-------
 pkgs/top-level/all-packages.nix               |  1 -
 2 files changed, 21 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/science/math/maxima/default.nix b/pkgs/applications/science/math/maxima/default.nix
index 443e284a8580..66fece22c7b2 100644
--- a/pkgs/applications/science/math/maxima/default.nix
+++ b/pkgs/applications/science/math/maxima/default.nix
@@ -1,4 +1,5 @@
 { stdenv
+, autoreconfHook
 , fetchurl
 , fetchpatch
 , makeWrapper
@@ -12,9 +13,13 @@
 , withTk     ? false, tk
   # The test suite is disabled since 5.42.2 because of the following issues:
   #
-  #   Errors found in /build/maxima-5.42.2/share/linearalgebra/rtest_matrixexp.mac, problems:
+  #   Error(s) found:
+  #   /build/maxima-5.44.0/share/linearalgebra/rtest_matrixexp.mac problems:
   #   (20 21 22)
-  #   3 tests failed out of 3,988 total tests.
+  #   Tests that were expected to fail but passed:
+  #   /build/maxima-5.44.0/share/vector/rtest_vect.mac problem:
+  #   (19)
+  #   3 tests failed out of 16,184 total tests.
   #
   # These failures don't look serious. It would be nice to fix them, but I
   # don't know how and probably won't have the time to find out.
@@ -51,14 +56,16 @@ let
 in stdenv.mkDerivation rec {
 
   pname   = "maxima";
-  version = "5.42.2";
+  version = "5.44.0";
   name    = "${pname}-${version}";
 
   src = fetchurl {
     url = "mirror://sourceforge/${pname}/${name}.tar.gz";
-    sha256 = "0kdncy6137sg3rradirxzj10mkcvafxd892zlclwhr9sa7b12zhn";
+    sha256 = "1v6jr5s6hhj6r18gfk6hgxk2qd6z1dxkrjq9ss2z1y6sqi45wgyr";
   };
 
+  nativeBuildInputs = [ autoreconfHook ];
+
   buildInputs =  [
     makeWrapper
     perl
@@ -72,6 +79,16 @@ in stdenv.mkDerivation rec {
     gnuplot
   ];
 
+  postPatch = ''
+    # Some build scripts now executes `/usr/bin/env perl` instead of
+    # `/usr/bin/perl` even where plain `perl` just works.
+    # The correct fix upstream would be adding `--with-perl` option to
+    # ./configure to support Perl interpreters that not in PATH.
+    # See https://sourceforge.net/p/maxima/code/ci/aa7d8228f369821aa6cbf14a6f7e552bb771e247
+    find doc/info -type f -exec \
+      sed -ie "s|/usr/bin/env perl|${perl}/bin/perl|" {} \;
+  '';
+
   postInstall = ''
     # Make sure that maxima can find its runtime dependencies.
     for prog in "$out/bin/"*; do
@@ -107,14 +124,6 @@ in stdenv.mkDerivation rec {
       rev  = "07d6c37d18811e2b377a9689790a7c5e24da16ba";
       hash = "0fvi3rcjv6743sqsbgdzazy9jb6r1p1yq63zyj9fx42wd1hgf7yx";
     })
-
-    # upstream bug https://sourceforge.net/p/maxima/bugs/2520/ (not fixed)
-    # introduced in https://trac.sagemath.org/ticket/13364
-    (fetchPatchFromSage {
-      name = "0001-taylor2-Avoid-blowing-the-stack-when-diff-expand-isn.patch";
-      rev  = "07d6c37d18811e2b377a9689790a7c5e24da16ba";
-      hash = "0xa0b6cr458zp7lc7qi0flv5ar0r3ivsqhjl0c3clv86di2y522d";
-    })
   ] ++ stdenv.lib.optionals withEcl [
     # build fasl, needed for ECL support
     (fetchPatchFromSage {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd0e8d305ac6..5d70ada1b9e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26729,7 +26729,6 @@ in
 
   maxima = callPackage ../applications/science/math/maxima { };
   maxima-ecl = maxima.override {
-    ecl = ecl_16_1_2;
     withEcl = true;
     withSbcl = false;
   };
