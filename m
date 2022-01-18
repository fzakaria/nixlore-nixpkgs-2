From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/perl-modules/generic/builder.sh
Date: Tue, 18 Jan 2022 15:09:32 +0000
Message-ID: <155487.patch.82f4e64f290e@nixpkgs.nixlore.dev>
In-Reply-To: <155487@nixpkgs.nixlore.dev>
References: <155487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155487/commits/82f4e64f290ea419378ebbeea40cfd07fba9208a
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Zak B. Elep <zakame@zakame.net>
---
 pkgs/development/perl-modules/generic/builder.sh | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/perl-modules/generic/builder.sh b/pkgs/development/perl-modules/generic/builder.sh
index 0613b0595fc1..334f12c1a128 100644
--- a/pkgs/development/perl-modules/generic/builder.sh
+++ b/pkgs/development/perl-modules/generic/builder.sh
@@ -23,11 +23,7 @@ preConfigure() {
     done
 
     # https://metacpan.org/pod/ExtUtils::MakeMaker#Static-Linking-of-a-new-Perl-Binary
-    if [ "$LINKTYPE" = "static" ]; then
-        perl Makefile.PL PREFIX=$out INSTALLDIRS=site $makeMakerFlags PERL=$(type -P perl) FULLPERL=\"$fullperl/bin/perl\" LINKTYPE=static
-    else
-        perl Makefile.PL PREFIX=$out INSTALLDIRS=site $makeMakerFlags PERL=$(type -P perl) FULLPERL=\"$fullperl/bin/perl\"
-    fi
+    perl Makefile.PL PREFIX=$out INSTALLDIRS=site $makeMakerFlags PERL=$(type -P perl) FULLPERL=\"$fullperl/bin/perl\" LINKTYPE="${LINKTYPE:-dynamic}"
 }
 
 if test -n "$perlPreHook"; then
