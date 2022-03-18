From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.NetSSLeay: add patch fixing build on macos monterey
Date: Fri, 18 Mar 2022 00:18:37 +0000
Message-ID: <164658.patch.7c8f58ec412a@nixpkgs.nixlore.dev>
In-Reply-To: <164658@nixpkgs.nixlore.dev>
References: <164658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164658/commits/7c8f58ec412aa5e41ae66ddbeb3d47f4c251168e
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../net-ssleay-1.88-macos-monterey.patch      | 52 +++++++++++++++++++
 pkgs/top-level/perl-packages.nix              |  3 +-
 2 files changed, 54 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/perl-modules/net-ssleay-1.88-macos-monterey.patch

diff --git a/pkgs/development/perl-modules/net-ssleay-1.88-macos-monterey.patch b/pkgs/development/perl-modules/net-ssleay-1.88-macos-monterey.patch
new file mode 100644
index 000000000000..a38e24b67623
--- /dev/null
+++ b/pkgs/development/perl-modules/net-ssleay-1.88-macos-monterey.patch
@@ -0,0 +1,52 @@
+Based on upstream d7d89ce1965473da97b65fe0620c2ad49bd80839 and
+d798aac9af69e052ddb9c58a9bf3642d388abb90 adjusted to apply cleanly
+to NetSSLeay 1.88
+
+--- a/Makefile.PL
++++ b/Makefile.PL
+@@ -2,6 +2,7 @@ use 5.8.1;
+ 
+ use strict;
+ use warnings;
++use English qw( $OSNAME -no_match_vars );
+ use ExtUtils::MakeMaker;
+ use Config;
+ use File::Spec;
+@@ -33,6 +34,7 @@ my %eumm_args = (
+   VERSION_FROM => 'lib/Net/SSLeay.pm',
+   MIN_PERL_VERSION => '5.8.1',
+   CONFIGURE_REQUIRES => {
++    'English' => '0',
+     'ExtUtils::MakeMaker' => '0',
+   },
+   TEST_REQUIRES => {
+@@ -142,8 +144,27 @@ sub ssleay_get_build_opts {
+     for ("$prefix/include", "$prefix/inc32", '/usr/kerberos/include') {
+       push @{$opts->{inc_paths}}, $_ if -f "$_/openssl/ssl.h";
+     }
+-    for ($prefix, "$prefix/lib64", "$prefix/lib", "$prefix/out32dll") {
+-      push @{$opts->{lib_paths}}, $_ if -d $_;
++
++    # Directory order matters. With macOS Monterey a poisoned dylib is
++    # returned if the directory exists without the desired
++    # library. See GH-329 for more information. With Strawberry Perl
++    # 5.26 and later the paths must be in different order or the link
++    # phase fails.
++    my @try_lib_paths = (
++	["$prefix/lib64", "$prefix/lib", "$prefix/out32dll", $prefix] => sub {$OSNAME eq 'darwin' },
++	[$prefix, "$prefix/lib64", "$prefix/lib", "$prefix/out32dll"] => sub { 1 },
++	);
++
++    while (
++	!defined $opts->{lib_paths}
++	&& defined( my $dirs = shift @try_lib_paths )
++	&& defined( my $cond = shift @try_lib_paths )
++    ) {
++	if ( $cond->() ) {
++	    foreach my $dir (@{$dirs}) {
++		push @{$opts->{lib_paths}}, $dir if -d $dir;
++	    }
++	}
+     }
+ 
+     my $rsaref  = ssleay_is_rsaref();
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index fe55ab9f57c3..3435eeee25e4 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -16685,7 +16685,8 @@ let
       url = "mirror://cpan/authors/id/C/CH/CHRISN/Net-SSLeay-1.88.tar.gz";
       sha256 = "1pfgh4h3szcpvqlcimc60pjbk9zwls99x5863sva0wc47i4dl010";
     };
-    buildInputs = [ pkgs.openssl ];
+    patches = [ ../development/perl-modules/net-ssleay-1.88-macos-monterey.patch ];
+    buildInputs = [ pkgs.openssl pkgs.zlib ];
     doCheck = false; # Test performs network access.
     preConfigure = ''
       mkdir openssl
