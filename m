From: "volth" <volth@volth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] undo efc70eb6d7c3755ca7b6e6293439463f2c80b032
Date: Tue, 06 Oct 2020 08:29:36 +0000
Message-ID: <99709.patch.5481e02ebad0@nixpkgs.nixlore.dev>
In-Reply-To: <99709@nixpkgs.nixlore.dev>
References: <99709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99709/commits/5481e02ebad0425488697f15c21eb8dca28cb5d3
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...01-HACK-Assumes-Expat-paths-are-good.patch | 40 +++++++++----------
 1 file changed, 19 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/perl-modules/xml-parser-0001-HACK-Assumes-Expat-paths-are-good.patch b/pkgs/development/perl-modules/xml-parser-0001-HACK-Assumes-Expat-paths-are-good.patch
index f66ed0dfe019..add6d9df3b7f 100644
--- a/pkgs/development/perl-modules/xml-parser-0001-HACK-Assumes-Expat-paths-are-good.patch
+++ b/pkgs/development/perl-modules/xml-parser-0001-HACK-Assumes-Expat-paths-are-good.patch
@@ -16,30 +16,28 @@ diff --git a/Makefile.PL b/Makefile.PL
 index 505d1df..fc38b76 100644
 --- a/Makefile.PL
 +++ b/Makefile.PL
-@@ -28,12 +28,18 @@ foreach (@ARGV) {
+@@ -29,12 +29,17 @@ foreach (@ARGV) {
  @ARGV = @replacement_args;
  
  unless (
--  check_lib(     # fill in what you prompted the user for here
--    lib => [qw(expat)],
--    header => ['expat.h'],
--    incpath => $expat_incpath,
--    ($expat_libpath?
--    (libpath => $expat_libpath):()),
--  )) {
-+  #check_lib(     # fill in what you prompted the user for here
-+  #  lib => [qw(expat)],
-+  #  header => ['expat.h'],
-+  #  incpath => $expat_incpath,
-+  #  ($expat_libpath?
-+  #  (libpath => $expat_libpath):()),
-+  #)
-+  # The check_lib implementation fails horribly with cross-compilation.
-+  # We are giving known good paths to expat.
-+  # And in all cases, the previous behaviour of not actually failing
-+  # seemed to work just fine :/.
-+  false
-+  ) {
+-    check_lib(    # fill in what you prompted the user for here
+-        lib     => [qw(expat)],
+-        header  => ['expat.h'],
+-        incpath => $expat_incpath,
+-        ( $expat_libpath ? ( libpath => $expat_libpath ) : () ),
+-    )
++    #check_lib(    # fill in what you prompted the user for here
++    #    lib     => [qw(expat)],
++    #    header  => ['expat.h'],
++    #    incpath => $expat_incpath,
++    #    ( $expat_libpath ? ( libpath => $expat_libpath ) : () ),
++    #)
++    # The check_lib implementation fails horribly with cross-compilation.
++    # We are giving known good paths to expat.
++    # And in all cases, the previous behaviour of not actually failing
++    # seemed to work just fine :/.
++    false
+ ) {
      warn <<'Expat_Not_Installed;';
  
 -- 
