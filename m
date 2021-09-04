From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.PkgConfig fails to cross-compile
Date: Sat, 04 Sep 2021 14:49:59 +0000
Message-ID: <115170.c912986431@nixpkgs.nixlore.dev>
In-Reply-To: <115170@nixpkgs.nixlore.dev>
References: <115170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115170#issuecomment-912986431
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stigtsp @r-burns @alyssais considering the failure in the `Makefile.PL` here

```
Can't load module File::Glob, dynamic loading not available in this perl.
  (You may need to build a new perl executable which either supports
  dynamic loading or has the File::Glob module statically linked into it.)
 at ./lib/PkgConfig.pm line 33.
```

actually comes from a failing [`do { ./require "./lib/PkgConfig.pm"; $PkgConfig::VERSION; }`](https://github.com/PerlPkgConfig/perl-PkgConfig/blob/fdbdcc0f1364307f499e8cff162e951a2c8ed435/Makefile.PL#L96), so a simple fix might be this:

```diff
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -17207,13 +17207,19 @@ let
     };
   };
 
-  PkgConfig = buildPerlPackage {
+  PkgConfig = buildPerlPackage rec {
     pname = "PkgConfig";
     version = "0.25026";
     src = fetchurl {
       url = "mirror://cpan/authors/id/P/PL/PLICEASE/PkgConfig-0.25026.tar.gz";
       sha256 = "1862hzlkibqsgynrnwg43acycp4rlsv19gsybjwq39nnqb9mxfjd";
     };
+  # support cross-compilation by simplifying the way we get version during build
+    postPatch = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
+      substituteInPlace Makefile.PL --replace \
+        'do { require "./lib/PkgConfig.pm"; $PkgConfig::VERSION; }' \
+        '"${version}"'
+    '';
     meta = {
       description = "Pure-Perl Core-Only replacement for pkg-config";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
```

This has allowed me to cross-build on x86_64-linux:

```
% nix-build -A pkgsCross.aarch64-multiplatform.perlPackages.PkgConfig
this derivation will be built:
  /nix/store/nnq3c5raqfydxcjw6781bm44bkalv7hl-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026.drv
building '/nix/store/nnq3c5raqfydxcjw6781bm44bkalv7hl-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026.drv'...
unpacking sources
unpacking source archive /nix/store/7ynm9y16x7wi4237vni5arjnn6l6np7c-PkgConfig-0.25026.tar.gz
source root is PkgConfig-0.25026
setting SOURCE_DATE_EPOCH to timestamp 1605090835 of file PkgConfig-0.25026/META.yml
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
patching ./script/pkg-config...
patching ./script/ppkg-config...
patching ./script/pkg-config.pl...
patching ./maint/cip-before-install...
patching ./maint/releaseprep...
patching ./lib/PkgConfig.pm...
patching ./t/00-load.t...
patching ./t/data/iterfiles_template...
patching ./t/02-iterfiles-FLISTaa.t...
patching ./t/02-iterfiles-FLISTai.t...
patching ./t/02-iterfiles-FLISTab.t...
patching ./t/02-iterfiles-FLISTal.t...
patching ./t/02-iterfiles-FLISTah.t...
patching ./t/02-iterfiles-FLISTaf.t...
patching ./t/02-iterfiles-FLISTae.t...
patching ./t/02-iterfiles-FLISTaj.t...
patching ./t/02-iterfiles-FLISTag.t...
patching ./t/02-iterfiles-FLISTad.t...
patching ./t/02-iterfiles-FLISTak.t...
patching ./t/PkgConfigTest.pm...
patching ./t/01-script_detailed.t...
patching ./t/02-iterfiles-FLISTac.t...
Checking if your kit is complete...
Looks good
Generating a Unix-style Makefile
Writing Makefile for PkgConfig
no configure script, doing nothing
building
build flags: SHELL=/nix/store/dpjnjrqbgbm8a5wvi1hya01vd8wyvsq4-bash-4.4-p23/bin/bash
cp lib/PkgConfig.pm blib/lib/PkgConfig.pm
cp script/pkg-config.pl blib/script/pkg-config.pl
"/nix/store/b7xp7jk3z77dkbr4i779n2iprja2i16n-perl-5.34.0-aarch64-unknown-linux-gnu-mini/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/pkg-config.pl
cp script/ppkg-config blib/script/ppkg-config
"/nix/store/b7xp7jk3z77dkbr4i779n2iprja2i16n-perl-5.34.0-aarch64-unknown-linux-gnu-mini/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/ppkg-config
Manifying 2 pod documents
Manifying 1 pod document
installing
install flags: SHELL=/nix/store/dpjnjrqbgbm8a5wvi1hya01vd8wyvsq4-bash-4.4-p23/bin/bash pkgconfigdir=/nix/store/6kx5hrfrm8xrsnvaffyx26r1yvhzj3rz-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026/lib/pkgconfig m4datadir=/nix/store/6kx5hrfrm8xrsnvaffyx26r1yvhzj3rz-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026/share/aclocal aclocaldir=/nix/store/6kx5hrfrm8xrsnvaffyx26r1yvhzj3rz-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026/share/aclocal install
Manifying 2 pod documents
Manifying 1 pod document
Installing /nix/store/6kx5hrfrm8xrsnvaffyx26r1yvhzj3rz-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026/lib/perl5/site_perl/5.34.0/PkgConfig.pm
Installing /nix/store/6kx5hrfrm8xrsnvaffyx26r1yvhzj3rz-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026/share/man/man1/ppkg-config.1
Installing /nix/store/6kx5hrfrm8xrsnvaffyx26r1yvhzj3rz-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026/share/man/man1/pkg-config.pl.1
Installing /nix/store/6kx5hrfrm8xrsnvaffyx26r1yvhzj3rz-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026/share/man/man3/PkgConfig.3
Installing /nix/store/6kx5hrfrm8xrsnvaffyx26r1yvhzj3rz-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026/bin/ppkg-config
Installing /nix/store/6kx5hrfrm8xrsnvaffyx26r1yvhzj3rz-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026/bin/pkg-config.pl
Appending installation info to /nix/store/6kx5hrfrm8xrsnvaffyx26r1yvhzj3rz-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026/lib/perl5/5.34.0/aarch64-linux/perllocal.pod
post-installation fixup
Moving /nix/store/6kx5hrfrm8xrsnvaffyx26r1yvhzj3rz-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026/share/man/man3 to /nix/store/cc1q39qw3m5829gcwsll2g5nhh6l7a4d-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026-devdoc/share/man/man3
rmdir: failed to remove '/nix/store/6kx5hrfrm8xrsnvaffyx26r1yvhzj3rz-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026/share/man': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/6kx5hrfrm8xrsnvaffyx26r1yvhzj3rz-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026
gzipping man pages under /nix/store/6kx5hrfrm8xrsnvaffyx26r1yvhzj3rz-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026/share/man/
aarch64-unknown-linux-gnu-strip is /nix/store/dmmz3hm1kjcrnrj4vjiwlgfxl3vdzar1-aarch64-unknown-linux-gnu-binutils-2.35.1/bin/aarch64-unknown-linux-gnu-strip
stripping (with command aarch64-unknown-linux-gnu-strip and flags -S) in /nix/store/6kx5hrfrm8xrsnvaffyx26r1yvhzj3rz-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026/lib  /nix/store/6kx5hrfrm8xrsnvaffyx26r1yvhzj3rz-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026/bin 
patching script interpreter paths in /nix/store/6kx5hrfrm8xrsnvaffyx26r1yvhzj3rz-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026
/nix/store/6kx5hrfrm8xrsnvaffyx26r1yvhzj3rz-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026/lib/perl5/site_perl/5.34.0/PkgConfig.pm: interpreter directive changed from "#!/usr/bin/perl -I/nix/store/a9n06p3xjrdcnnnik46m50a8df49lrwj-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.34.0 -I/nix/store/a9n06p3xjrdcnnnik46m50a8df49lrwj-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.34.0/aarch64-linux -I/nix/store/6kx5hrfrm8xrsnvaffyx26r1yvhzj3rz-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026/lib/perl5/site_perl" to "/nix/store/a9n06p3xjrdcnnnik46m50a8df49lrwj-perl-5.34.0-aarch64-unknown-linux-gnu/bin/perl -I/nix/store/a9n06p3xjrdcnnnik46m50a8df49lrwj-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.34.0 -I/nix/store/a9n06p3xjrdcnnnik46m50a8df49lrwj-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.34.0/aarch64-linux -I/nix/store/6kx5hrfrm8xrsnvaffyx26r1yvhzj3rz-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026/lib/perl5/site_perl"
checking for references to /tmp/nix-build-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026.drv-0/ in /nix/store/6kx5hrfrm8xrsnvaffyx26r1yvhzj3rz-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026...
shrinking RPATHs of ELF executables and libraries in /nix/store/cc1q39qw3m5829gcwsll2g5nhh6l7a4d-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026-devdoc
gzipping man pages under /nix/store/cc1q39qw3m5829gcwsll2g5nhh6l7a4d-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026-devdoc/share/man/
aarch64-unknown-linux-gnu-strip is /nix/store/dmmz3hm1kjcrnrj4vjiwlgfxl3vdzar1-aarch64-unknown-linux-gnu-binutils-2.35.1/bin/aarch64-unknown-linux-gnu-strip
patching script interpreter paths in /nix/store/cc1q39qw3m5829gcwsll2g5nhh6l7a4d-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026-devdoc
checking for references to /tmp/nix-build-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026.drv-0/ in /nix/store/cc1q39qw3m5829gcwsll2g5nhh6l7a4d-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026-devdoc...
/nix/store/6kx5hrfrm8xrsnvaffyx26r1yvhzj3rz-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026
```

I'll post a PR shortly for your review :muscle:
