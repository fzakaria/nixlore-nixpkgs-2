From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildPerlPackage: use LINKTYPE=static when building statically
Date: Tue, 18 Jan 2022 15:09:31 +0000
Message-ID: <155487.patch.fe31e3e2bd40@nixpkgs.nixlore.dev>
In-Reply-To: <155487@nixpkgs.nixlore.dev>
References: <155487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155487/commits/fe31e3e2bd40bcef9e52bd98def871808d33881d
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/perl.section.md          | 4 ++++
 pkgs/development/perl-modules/generic/builder.sh  | 7 ++++++-
 pkgs/development/perl-modules/generic/default.nix | 2 ++
 3 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/perl.section.md b/doc/languages-frameworks/perl.section.md
index 9bfd209fec5a..95afc0eab89e 100644
--- a/doc/languages-frameworks/perl.section.md
+++ b/doc/languages-frameworks/perl.section.md
@@ -157,3 +157,7 @@ The output can be pasted into `pkgs/top-level/perl-packages.nix` or wherever els
 ### Cross-compiling modules {#ssec-perl-cross-compilation}
 
 Nixpkgs has experimental support for cross-compiling Perl modules. In many cases, it will just work out of the box, even for modules with native extensions. Sometimes, however, the Makefile.PL for a module may (indirectly) import a native module. In that case, you will need to make a stub for that module that will satisfy the Makefile.PL and install it into `lib/perl5/site_perl/cross_perl/${perl.version}`. See the `postInstall` for `DBI` for an example.
+
+### Static linking {#ssec-perl-static-linking}
+
+When using `pkgsStatic` to build a perl module, the `configurePhase` will run `perl Makefile.PL` with `LINKTYPE=static` cf [ExtUtils::MakeMaker's doc](https://metacpan.org/pod/ExtUtils::MakeMaker#Static-Linking-of-a-new-Perl-Binary).
diff --git a/pkgs/development/perl-modules/generic/builder.sh b/pkgs/development/perl-modules/generic/builder.sh
index 9b42401fc4dc..0613b0595fc1 100644
--- a/pkgs/development/perl-modules/generic/builder.sh
+++ b/pkgs/development/perl-modules/generic/builder.sh
@@ -22,7 +22,12 @@ preConfigure() {
         fi
     done
 
-    perl Makefile.PL PREFIX=$out INSTALLDIRS=site $makeMakerFlags PERL=$(type -P perl) FULLPERL=\"$fullperl/bin/perl\"
+    # https://metacpan.org/pod/ExtUtils::MakeMaker#Static-Linking-of-a-new-Perl-Binary
+    if [ "$LINKTYPE" = "static" ]; then
+        perl Makefile.PL PREFIX=$out INSTALLDIRS=site $makeMakerFlags PERL=$(type -P perl) FULLPERL=\"$fullperl/bin/perl\" LINKTYPE=static
+    else
+        perl Makefile.PL PREFIX=$out INSTALLDIRS=site $makeMakerFlags PERL=$(type -P perl) FULLPERL=\"$fullperl/bin/perl\"
+    fi
 }
 
 if test -n "$perlPreHook"; then
diff --git a/pkgs/development/perl-modules/generic/default.nix b/pkgs/development/perl-modules/generic/default.nix
index 9beacd65a646..5d07e006d0db 100644
--- a/pkgs/development/perl-modules/generic/default.nix
+++ b/pkgs/development/perl-modules/generic/default.nix
@@ -17,6 +17,8 @@ toPerlModule(stdenv.mkDerivation (
 
     checkTarget = "test";
 
+    LINKTYPE = if stdenv.targetPlatform.isStatic then "static" else "dynamic";
+
     # Prevent CPAN downloads.
     PERL_AUTOINSTALL = "--skipdeps";
 
