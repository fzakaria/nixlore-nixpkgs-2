From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Wed, 03 Nov 2021 22:18:31 +0000
Message-ID: <142602.c960234122@nixpkgs.nixlore.dev>
In-Reply-To: <142602@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#issuecomment-960234122
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no binfmt enabled

```nix
[artturin@nixos:~/nixpkgs]$ nix build .#pkgsCross.aarch64-multiplatform.git .#pkgsCross.aarch64-multiplatform.i3 .#pkgsCross.aarch64-multiplatform.sway .#pkgsCross.aarch64-multiplatform.dconf .#pkgsCross.aarch64-m
ultiplatform.gdk-pixbuf .#pkgsCross.aarch64-multiplatform.libgudev .#pkgsCross.aarch64-multiplatform.libnotify .#pkgsCross.aarch64-multiplatform.librsvg .#pkgsCross.aarch64-multiplatform.pango .#pkgsCross.aarch64-
multiplatform.wayland .#pkgsCross.aarch64-multiplatform.python3Packages.xpybutil .#pkgsCross.aarch64-multiplatform.gi-docgen .#pkgsCross.aarch64-multiplatform.autogen .#pkgsCross.aarch64-multiplatform.help2man .#p
kgsCross.aarch64-multiplatform.itstool .#pkgsCross.aarch64-multiplatform.ghostscript .#pkgsCross.aarch64-multiplatform.libapparmor .#pkgsCross.aarch64-multiplatform.pax-utils .#pkgsCross.aarch64-multiplatform.puls
eaudio .#pkgsCross.aarch64-multiplatform.xcbutilxrm .#pkgsCross.aarch64-multiplatform.graphviz .#pkgsCross.aarch64-multiplatform.groff .#pkgsCross.aarch64-multiplatform.opensp .#pkgsCross.aarch64-multiplatform.doc
book2x .#pkgsCross.aarch64-multiplatform.perlPackages.X11XCB
[2/17/493 built, 3 copied (8.4/8.5 MiB), 1.5 MiB DL] building aarch64-unknown-linux-gnu-binutils-2.35.2 (buildP
error: interrupted by the user

[artturin@nixos:~/nixpkgs]$ nix build .#pkgsCross.aarch64-multiplatform.git .#pkgsCross.aarch64-multiplatform.i3 .#pkgsCross.aarch64-multiplatform.sway .#pkgsCross.aarch64-multiplatform.dconf .#pkgsCross.aarch64-m
ultiplatform.gdk-pixbuf .#pkgsCross.aarch64-multiplatform.libgudev .#pkgsCross.aarch64-multiplatform.libnotify .#pkgsCross.aarch64-multiplatform.librsvg .#pkgsCross.aarch64-multiplatform.pango .#pkgsCross.aarch64-
multiplatform.wayland .#pkgsCross.aarch64-multiplatform.python3Packages.xpybutil .#pkgsCross.aarch64-multiplatform.gi-docgen .#pkgsCross.aarch64-multiplatform.autogen .#pkgsCross.aarch64-multiplatform.help2man .#p
kgsCross.aarch64-multiplatform.itstool .#pkgsCross.aarch64-multiplatform.ghostscript .#pkgsCross.aarch64-multiplatform.libapparmor .#pkgsCross.aarch64-multiplatform.pax-utils .#pkgsCross.aarch64-multiplatform.puls
eaudio .#pkgsCross.aarch64-multiplatform.xcbutilxrm .#pkgsCross.aarch64-multiplatform.graphviz .#pkgsCross.aarch64-multiplatform.groff .#pkgsCross.aarch64-multiplatform.opensp .#pkgsCross.aarch64-multiplatform.doc
book2x .#pkgsCross.aarch64-multiplatform.perlPackages.X11XCB --keep-going
error: builder for '/nix/store/714cays925py5vi7zfk22xawiw2xmp8l-libxml2-aarch64-unknown-linux-gnu-2.9.12.drv' failed with exit code 1;
       last 10 log lines:
       > make[2]: Entering directory '/build/libxml2-2.9.12/fuzz'
       > make[2]: Nothing to be done for 'all'.
       > make[2]: Leaving directory '/build/libxml2-2.9.12/fuzz'
       > Making all in xstc
       > make[2]: Entering directory '/build/libxml2-2.9.12/xstc'
       > make[2]: Nothing to be done for 'all'.
       > make[2]: Leaving directory '/build/libxml2-2.9.12/xstc'
       > make[1]: Leaving directory '/build/libxml2-2.9.12'
       > installing
       > substitute(): ERROR: file 'python/libxml2mod.la' does not exist
       For full logs, run 'nix log /nix/store/714cays925py5vi7zfk22xawiw2xmp8l-libxml2-aarch64-unknown-linux-gnu-2.9.12.drv'.
error: builder for '/nix/store/ccja3m6mkfr4421kcf2k9zl30jb8hn21-perl5.34.0-ExtUtils-PkgConfig-aarch64-unknown-linux-gnu-1.16.drv' failed with exit code 2;
       last 10 log lines:
       > *** ExtUtils::PkgConfig requires the pkg-config utility, but it doesn't
       > *** seem to be in your PATH.  Is it correctly installed?
       > ***  PATH=/nix/store/x3nyj69alqqzm68a014z38xbf7g533i0-aarch64-unknown-linux-gnu-pkg-config-wrapper-0.29.2/bin:/nix/store/kck6s2ixxxz4s5265pn0n1b1mn3ni626-perl-5.34.0-aarch64-unknown-linux-gnu-mini/bin:/ni
x/store/c7mwhb56d18aj4nl0g2hs2203cn6z5pk-patchelf-0.13/bin:/nix/store/rdn4xpgg6sgzajgsyswhpr2l7l6x8xzq-aarch64-unknown-linux-gnu-stage-final-gcc-debug-wrapper-9.3.0/bin:/nix/store/nh2lxgg5ygf1hfr3sc6m5744f6f4xhg9-
aarch64-unknown-linux-gnu-stage-final-gcc-debug-9.3.0/bin:/nix/store/08h5javjz33sk2y3kjvgz25qjwijzz5k-glibc-aarch64-unknown-linux-gnu-2.33-56-bin/bin:/nix/store/lk9kdd0nnky0d46yirl1f1fv76rhlk6g-coreutils-9.0/bin:/
nix/store/kfq3mlp14xj8bmqjimsf33mdj9h0rf7p-aarch64-unknown-linux-gnu-binutils-wrapper-2.35.2/bin:/nix/store/rgp09g3i6x5c3dg8iwkrqgixxwlfl4r5-aarch64-unknown-linux-gnu-binutils-2.35.2/bin:/nix/store/lk9kdd0nnky0d46
yirl1f1fv76rhlk6g-coreutils-9.0/bin:/nix/store/ln78ynparnypvmp7sjnkh9fjbpw8y2hq-findutils-4.8.0/bin:/nix/store/3hiz94m6fwhagmf2iiblcfdarg0sjzkp-diffutils-3.8/bin:/nix/store/m0wza2i9l6ch0k2p84b916zz1ayc7rav-gnused-
4.8/bin:/nix/store/nxaf2ph82bbj0cd0jb6qaa2vdk9ag0bj-gnugrep-3.7/bin:/nix/store/c49dkb82xbclvrlw4vmfp5fq72jab5hl-gawk-5.1.0/bin:/nix/store/zacy182lns3q7shd2gq04bd5ia7dcn56-gnutar-1.34/bin:/nix/store/aw4m1yw5ib2yvl2
bq4s5lplfhz09ivh4-gzip-1.11/bin:/nix/store/qzccgvkxkc1skggkf8a79srlbsisyv5z-bzip2-1.0.6.0.2-bin/bin:/nix/store/5nk90b0ms88syb5n9irgbyhll75c11ia-gnumake-4.3/bin:/nix/store/mvybrwylvigp7ll290z5v5dc7g6fa4v8-bash-5.1-
p8/bin:/nix/store/1r9yj4m7zz5qcs7w57f8j8j3sk7bjj0c-patch-2.7.6/bin:/nix/store/qymbfpn05i7i1123ynfap2n2myp6xxwh-xz-5.2.5-bin/bin
       > ***
       > no configure script, doing nothing
       > building
       > no Makefile, doing nothing
       > installing
       > install flags: SHELL=/nix/store/mvybrwylvigp7ll290z5v5dc7g6fa4v8-bash-5.1-p8/bin/bash pkgconfigdir=/nix/store/k25p2v3y397z7pmibri2b0fgsp1gfbzl-perl5.34.0-ExtUtils-PkgConfig-aarch64-unknown-linux-gnu-1.16/
lib/pkgconfig m4datadir=/nix/store/k25p2v3y397z7pmibri2b0fgsp1gfbzl-perl5.34.0-ExtUtils-PkgConfig-aarch64-unknown-linux-gnu-1.16/share/aclocal aclocaldir=/nix/store/k25p2v3y397z7pmibri2b0fgsp1gfbzl-perl5.34.0-ExtU
tils-PkgConfig-aarch64-unknown-linux-gnu-1.16/share/aclocal install
       > make: *** No rule to make target 'install'.  Stop.
       For full logs, run 'nix log /nix/store/ccja3m6mkfr4421kcf2k9zl30jb8hn21-perl5.34.0-ExtUtils-PkgConfig-aarch64-unknown-linux-gnu-1.16.drv'.
error: builder for '/nix/store/nv4qrc0x8m6jysafdwb3ny5i83al2qw1-perl5.34.0-IO-Tty-aarch64-unknown-linux-gnu-1.15.drv' failed with exit code 255;
       last 10 log lines:
       >   dynamic loading or has the IO module statically linked into it.)
       >  at /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Handle.pm line 268.
       > Compilation failed in require at /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Handle.pm line 268.
       > BEGIN failed--compilation aborted at /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Handle.pm line 268.
       > Compilation failed in require at /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Seekable.pm line 100.
       > BEGIN failed--compilation aborted at /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Seekable.pm line 100.
       > Compilation failed in require at /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/File.pm line 132.
       > BEGIN failed--compilation aborted at /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/File.pm line 132.
       > Compilation failed in require at Makefile.PL line 10.
       > BEGIN failed--compilation aborted at Makefile.PL line 10.
       For full logs, run 'nix log /nix/store/nv4qrc0x8m6jysafdwb3ny5i83al2qw1-perl5.34.0-IO-Tty-aarch64-unknown-linux-gnu-1.15.drv'.
error: builder for '/nix/store/304syrard3c6w98qqiy5kav5gm9sakvz-perl5.34.0-Module-Build-aarch64-unknown-linux-gnu-0.4231.drv' failed with exit code 2;
       last 10 log lines:
       > inc_bundling_support....disabled
       >   requires:
       >     ! inc::latest is not installed
       >
       > ERRORS/WARNINGS FOUND IN PREREQUISITES.  You may wish to install the versions
       > of the modules indicated above before proceeding with this installation
       >
       > Attempt to reload Scalar/Util.pm aborted.
       > Compilation failed in require at /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/Data/Dumper.pm line 314.
       > Couldn't run Build.PL: No such file or directory at lib/Module/Build/Compat.pm line 341.
       For full logs, run 'nix log /nix/store/304syrard3c6w98qqiy5kav5gm9sakvz-perl5.34.0-Module-Build-aarch64-unknown-linux-gnu-0.4231.drv'.
error: builder for '/nix/store/d7dbwwpccghj0b3hsaig53yf3z36k8d4-perl5.34.0-Params-Util-aarch64-unknown-linux-gnu-1.102.drv' failed with exit code 255;
       last 10 log lines:
       > BEGIN failed--compilation aborted at /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Handle.pm line 268.
       > Compilation failed in require at /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Seekable.pm line 100.
       > BEGIN failed--compilation aborted at /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Seekable.pm line 100.
       > Compilation failed in require at /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/File.pm line 132.
       > BEGIN failed--compilation aborted at /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/File.pm line 132.
       > Compilation failed in require at inc/latest/private.pm line 10.
       > BEGIN failed--compilation aborted at inc/latest/private.pm line 10.
       > Compilation failed in require at inc/latest.pm line 5.
       > Compilation failed in require at Makefile.PL line 16.
       > BEGIN failed--compilation aborted at Makefile.PL line 16.
       For full logs, run 'nix log /nix/store/d7dbwwpccghj0b3hsaig53yf3z36k8d4-perl5.34.0-Params-Util-aarch64-unknown-linux-gnu-1.102.drv'.
error: builder for '/nix/store/f1952ma0pznqr0cpij4cq2ikgx90aicc-perl5.34.0-Test-LeakTrace-aarch64-unknown-linux-gnu-0.16.drv' failed with exit code 255;
       last 10 log lines:
       > patching ./xt/04_synopsis.t...
       > Can't load module Fcntl, dynamic loading not available in this perl.
       >   (You may need to build a new perl executable which either supports
       >   dynamic loading or has the Fcntl module statically linked into it.)
       >  at inc/Module/Install/Makefile.pm line 6.
       > Compilation failed in require at inc/Module/Install/Makefile.pm line 6.
       > BEGIN failed--compilation aborted at inc/Module/Install/Makefile.pm line 6.
       > Compilation failed in require at inc/Module/Install.pm line 309.
       > The 'makemaker_args' method does not exist in the 'inc' path!
       > Please remove the 'inc' directory and run Makefile.PL again to load it.
       For full logs, run 'nix log /nix/store/f1952ma0pznqr0cpij4cq2ikgx90aicc-perl5.34.0-Test-LeakTrace-aarch64-unknown-linux-gnu-0.16.drv'.
error: 1 dependencies of derivation '/nix/store/2wvravvh731cfrff391iyi5knf081blg-perl5.34.0-Module-Runtime-aarch64-unknown-linux-gnu-0.016.drv' failed to build
error: 1 dependencies of derivation '/nix/store/23qazc8hycywcqnxw2kkfm95z44brqhd-perl5.34.0-Parse-RecDescent-aarch64-unknown-linux-gnu-1.967015.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p9q8ij2r15j5l9vvr2ada0jyzwynpx0w-perl5.34.0-Tie-IxHash-aarch64-unknown-linux-gnu-1.23.drv' failed to build
error: builder for '/nix/store/apq7brk4ybsa4vlj0xxvwd1z0x0gfa0i-perl5.34.0-Test-utf8-aarch64-unknown-linux-gnu-1.02.drv' failed with exit code 255;
       last 10 log lines:
       > patching ./xt/003perlcritic.t...
       > Can't load module Fcntl, dynamic loading not available in this perl.
       >   (You may need to build a new perl executable which either supports
       >   dynamic loading or has the Fcntl module statically linked into it.)
       >  at inc/Module/Install/Makefile.pm line 6.
       > Compilation failed in require at inc/Module/Install/Makefile.pm line 6.
       > BEGIN failed--compilation aborted at inc/Module/Install/Makefile.pm line 6.
       > Compilation failed in require at inc/Module/Install.pm line 307.
       > The 'makemaker_args' method does not exist in the 'inc' path!
       > Please remove the 'inc' directory and run Makefile.PL again to load it.
       For full logs, run 'nix log /nix/store/apq7brk4ybsa4vlj0xxvwd1z0x0gfa0i-perl5.34.0-Test-utf8-aarch64-unknown-linux-gnu-1.02.drv'.
error: 1 dependencies of derivation '/nix/store/2a7byqvyalqk1yzvpbqrl02dv0hgvsvv-perl5.34.0-Data-OptList-aarch64-unknown-linux-gnu-0.110.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5j466p349h31ph15as0ibrd38jg9c5dv-perl5.34.0-Test-File-aarch64-unknown-linux-gnu-1.443.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mr3fvzs76x3fxms42ydpnbrrfmi2fj6q-perl5.34.0-Sub-Exporter-aarch64-unknown-linux-gnu-0.987.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9v149aj44k29h8si1zhv160vlljck21z-perl5.34.0-Cwd-Guard-aarch64-unknown-linux-gnu-0.05.drv' failed to build
error: builder for '/nix/store/pmy6yaji46kak42zs7kq3wsxqyj0qxw3-perl5.34.0-File-ShareDir-aarch64-unknown-linux-gnu-1.118.drv' failed with exit code 255;
       last 10 log lines:
       > BEGIN failed--compilation aborted at /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Handle.pm line 268.
       > Compilation failed in require at /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Seekable.pm line 100.
       > BEGIN failed--compilation aborted at /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Seekable.pm line 100.
       > Compilation failed in require at /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/File.pm line 132.
       > BEGIN failed--compilation aborted at /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/File.pm line 132.
       > Compilation failed in require at inc/latest/private.pm line 10.
       > BEGIN failed--compilation aborted at inc/latest/private.pm line 10.
       > Compilation failed in require at inc/latest.pm line 5.
       > Compilation failed in require at Makefile.PL line 18.
       > BEGIN failed--compilation aborted at Makefile.PL line 18.
       For full logs, run 'nix log /nix/store/pmy6yaji46kak42zs7kq3wsxqyj0qxw3-perl5.34.0-File-ShareDir-aarch64-unknown-linux-gnu-1.118.drv'.
error: builder for '/nix/store/764pw1ykkzdwysa3c6d3gyqwa9d6qsbm-perl5.34.0-Devel-GlobalDestruction-aarch64-unknown-linux-gnu-0.14.drv' failed with exit code 255;
       last 10 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/w8gnmyp5mrxkj10m1fmadjc1pnm0liy6-Devel-GlobalDestruction-0.14.tar.gz
       > source root is Devel-GlobalDestruction-0.14
       > setting SOURCE_DATE_EPOCH to timestamp 1477952747 of file Devel-GlobalDestruction-0.14/README
       > patching sources
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > Undefined subroutine &ExtUtils::HasCompiler::tempdir called at inc/ExtUtils/HasCompiler.pm line 16.
       > Compilation failed in require at Makefile.PL line 5.
       > BEGIN failed--compilation aborted at Makefile.PL line 5.
       For full logs, run 'nix log /nix/store/764pw1ykkzdwysa3c6d3gyqwa9d6qsbm-perl5.34.0-Devel-GlobalDestruction-aarch64-unknown-linux-gnu-0.14.drv'.
error: 2 dependencies of derivation '/nix/store/pivda72qf57n90zb4dcxaab8b9yn2gjl-perl5.34.0-Module-Build-Tiny-aarch64-unknown-linux-gnu-0.039.drv' failed to build
error: 2 dependencies of derivation '/nix/store/ai8jm73sikgihd6gkdrcqc2bx0jd3v8p-perl5.34.0-Devel-CheckCompiler-aarch64-unknown-linux-gnu-0.07.drv' failed to build
error: 2 dependencies of derivation '/nix/store/zq2py3rsa4h1dciwpscps5bj4x6mwhfn-perl5.34.0-Readonly-aarch64-unknown-linux-gnu-2.05.drv' failed to build
error: 2 dependencies of derivation '/nix/store/9yr15c99ilvpyrffs1yhxqvnh36l8gfl-perl5.34.0-IPC-Run-aarch64-unknown-linux-gnu-20200505.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dw849nxlamnxb6xix9xadxd20hraapjr-perl5.34.0-B-C-aarch64-unknown-linux-gnu-1.57.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5xzqqyx3rvk4w5424pjckkw2civ26hrw-perl5.34.0-Sub-Name-aarch64-unknown-linux-gnu-0.26.drv' failed to build
error: 3 dependencies of derivation '/nix/store/r3lxkb9ifvlivpg7n23fwx3827jzpwmi-perl5.34.0-Module-Build-XSUtil-aarch64-unknown-linux-gnu-0.19.drv' failed to build
error: builder for '/nix/store/1627z6csaj2c14bkwvlkl762pwlnknmc-perl5.34.0-XML-SAX-aarch64-unknown-linux-gnu-1.02.drv' failed with exit code 2;
       last 10 log lines:
       > Installing /nix/store/9b3sc4gia3q4dvri3m6yz81rnbzqs7bk-perl5.34.0-XML-SAX-aarch64-unknown-linux-gnu-1.02/share/man/man3/XML::SAX.3
       > Installing /nix/store/9b3sc4gia3q4dvri3m6yz81rnbzqs7bk-perl5.34.0-XML-SAX-aarch64-unknown-linux-gnu-1.02/share/man/man3/XML::SAX::ParserFactory.3
       > Installing /nix/store/9b3sc4gia3q4dvri3m6yz81rnbzqs7bk-perl5.34.0-XML-SAX-aarch64-unknown-linux-gnu-1.02/share/man/man3/XML::SAX::PurePerl.3
       > Installing /nix/store/9b3sc4gia3q4dvri3m6yz81rnbzqs7bk-perl5.34.0-XML-SAX-aarch64-unknown-linux-gnu-1.02/share/man/man3/XML::SAX::Intro.3
       > Installing /nix/store/9b3sc4gia3q4dvri3m6yz81rnbzqs7bk-perl5.34.0-XML-SAX-aarch64-unknown-linux-gnu-1.02/share/man/man3/XML::SAX::PurePerl::Reader.3
       > Installing /nix/store/9b3sc4gia3q4dvri3m6yz81rnbzqs7bk-perl5.34.0-XML-SAX-aarch64-unknown-linux-gnu-1.02/share/man/man3/XML::SAX::DocumentLocator.3
       > Appending installation info to /nix/store/9b3sc4gia3q4dvri3m6yz81rnbzqs7bk-perl5.34.0-XML-SAX-aarch64-unknown-linux-gnu-1.02/lib/perl5/5.34.0/aarch64-linux/perllocal.pod
       > Can't locate XML/SAX.pm in @INC (you may need to install the XML::SAX module) (@INC contains: /nix/store/kck6s2ixxxz4s5265pn0n1b1mn3ni626-perl-5.34.0-aarch64-unknown-linux-gnu-mini/lib/perl5/cross_perl/5.
34.0 /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0 /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-li
nux /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.34.0 /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/site_per
l/5.34.0/aarch64-linux /nix/store/593fixiry0r7xalij9zk99wbxd87107b-perl5.34.0-XML-NamespaceSupport-aarch64-unknown-linux-gnu-1.12/lib/perl5/site_perl/5.34.0 /nix/store/593fixiry0r7xalij9zk99wbxd87107b-perl5.34.0-X
ML-NamespaceSupport-aarch64-unknown-linux-gnu-1.12/lib/perl5/site_perl/5.34.0/aarch64-linux /nix/store/2wib6r2p6ym61hv2jvnnraj3n48vs0pv-perl5.34.0-XML-SAX-Base-aarch64-unknown-linux-gnu-1.09/lib/perl5/site_perl/5.
34.0 /nix/store/2wib6r2p6ym61hv2jvnnraj3n48vs0pv-perl5.34.0-XML-SAX-Base-aarch64-unknown-linux-gnu-1.09/lib/perl5/site_perl/5.34.0/aarch64-linux /nix/store/9b3sc4gia3q4dvri3m6yz81rnbzqs7bk-perl5.34.0-XML-SAX-aarch
64-unknown-linux-gnu-1.02/lib/perl5/site_perl .).
       > BEGIN failed--compilation aborted.
       > make: *** [Makefile:742: install_sax_pureperl] Error 2
       For full logs, run 'nix log /nix/store/1627z6csaj2c14bkwvlkl762pwlnknmc-perl5.34.0-XML-SAX-aarch64-unknown-linux-gnu-1.02.drv'.
error: 1 dependencies of derivation '/nix/store/88asqca7s7wklii3ixlk2gdqk22an3pw-perl5.34.0-Dist-CheckConflicts-aarch64-unknown-linux-gnu-0.11.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v65awrcqfj6xbdbr0lz9b09y4r3l3lkd-perl5.34.0-File-Copy-Recursive-aarch64-unknown-linux-gnu-0.45.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zpv6swakdzx1yiicysbjy6yw0jf78ilj-perl5.34.0-Module-Implementation-aarch64-unknown-linux-gnu-0.09.drv' failed to build
error: 3 dependencies of derivation '/nix/store/5nia7gs8cbc80j4iy2p04fxrvbbk588p-perl5.34.0-Mouse-aarch64-unknown-linux-gnu-2.5.10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zjry1hff0p1vwcp3j3lypg9ha62356ba-perl5.34.0-B-Hooks-EndOfScope-aarch64-unknown-linux-gnu-0.24.drv' failed to build
error: 1 dependencies of derivation '/nix/store/77g82l4lnsnc073npvzx2hgrla2nvhrl-perl5.34.0-Module-Runtime-Conflicts-aarch64-unknown-linux-gnu-0.003.drv' failed to build
error: 2 dependencies of derivation '/nix/store/py6z71mgmlwcp0asv85j4b0lpr1vwkzh-perl5.34.0-Package-Stash-aarch64-unknown-linux-gnu-0.39.drv' failed to build
error: 2 dependencies of derivation '/nix/store/z23w7yjkh94mzqxqgmy2qs3vyb7pygkj-perl5.34.0-Class-Load-aarch64-unknown-linux-gnu-0.25.drv' failed to build
error: 1 dependencies of derivation '/nix/store/czr4d59vfbxya7x8ywynq4nz48mmlxja-perl5.34.0-Devel-OverloadInfo-aarch64-unknown-linux-gnu-0.005.drv' failed to build
error: 3 dependencies of derivation '/nix/store/wkcahnlqaxsr4k2i1c7fnbzx3w36ynkf-perl5.34.0-Package-DeprecationManager-aarch64-unknown-linux-gnu-0.17.drv' failed to build
error: 2 dependencies of derivation '/nix/store/m00ycjxlim8d4942x6cgix44zwhp0dn8-perl5.34.0-namespace-clean-aarch64-unknown-linux-gnu-0.27.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qcwbbz2xkb8nzyb9x7bfnzrjrxl20apk-perl5.34.0-Class-Load-XS-aarch64-unknown-linux-gnu-0.10.drv' failed to build
error: builder for '/nix/store/pz5y7idw4n88c82m3qklgd61ijz4pqw3-perl5.34.0-XS-Object-Magic-aarch64-unknown-linux-gnu-0.05.drv' failed with exit code 255;
       last 10 log lines:
       > Compilation failed in require at /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Handle.pm line 268.
       > BEGIN failed--compilation aborted at /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Handle.pm line 268.
       > Compilation failed in require at /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Seekable.pm line 100.
       > BEGIN failed--compilation aborted at /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Seekable.pm line 100.
       > Compilation failed in require at /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/File.pm line 132.
       > BEGIN failed--compilation aborted at /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/File.pm line 132.
       > Compilation failed in require at /nix/store/ki5cfix0faimxska2f211lkfxmf1r62g-perl5.34.0-ExtUtils-Depends-aarch64-unknown-linux-gnu-0.8000/lib/perl5/site_perl/5.34.0/ExtUtils/Depends.pm line 114.
       > BEGIN failed--compilation aborted at /nix/store/ki5cfix0faimxska2f211lkfxmf1r62g-perl5.34.0-ExtUtils-Depends-aarch64-unknown-linux-gnu-0.8000/lib/perl5/site_perl/5.34.0/ExtUtils/Depends.pm line 114.
       > Compilation failed in require at Makefile.PL line 11.
       > BEGIN failed--compilation aborted at Makefile.PL line 11.
       For full logs, run 'nix log /nix/store/pz5y7idw4n88c82m3qklgd61ijz4pqw3-perl5.34.0-XS-Object-Magic-aarch64-unknown-linux-gnu-0.05.drv'.
error: builder for '/nix/store/zl86h0pd297v7gzj5cx8pfja54lzg8mx-perl5.34.0-AnyEvent-I3-aarch64-unknown-linux-gnu-0.17.drv' failed with exit code 255;
       last 10 log lines:
       > patching ./t/01-workspaces.t...
       > Can't load module Fcntl, dynamic loading not available in this perl.
       >   (You may need to build a new perl executable which either supports
       >   dynamic loading or has the Fcntl module statically linked into it.)
       >  at inc/Module/Install/Makefile.pm line 6.
       > Compilation failed in require at inc/Module/Install/Makefile.pm line 6.
       > BEGIN failed--compilation aborted at inc/Module/Install/Makefile.pm line 6.
       > Compilation failed in require at inc/Module/Install.pm line 309.
       > The 'makemaker_args' method does not exist in the 'inc' path!
       > Please remove the 'inc' directory and run Makefile.PL again to load it.
       For full logs, run 'nix log /nix/store/zl86h0pd297v7gzj5cx8pfja54lzg8mx-perl5.34.0-AnyEvent-I3-aarch64-unknown-linux-gnu-0.17.drv'.
error: 1 dependencies of derivation '/nix/store/sk72ipir1kagd14wa8hd9lm0n5y675c4-perl5.34.0-Moo-aarch64-unknown-linux-gnu-2.004004.drv' failed to build
error: 5 dependencies of derivation '/nix/store/88a9ay7xg7xbhhngf6fzn752ndsji5yv-perl5.34.0-Test-CleanNamespaces-aarch64-unknown-linux-gnu-0.24.drv' failed to build
error: 7 dependencies of derivation '/nix/store/dwdchivl62xqgj8qsra0ddvxnlclbb63-perl5.34.0-Moose-aarch64-unknown-linux-gnu-2.2013.drv' failed to build
error: 2 dependencies of derivation '/nix/store/53bysw158ydp3fgjx2n8si7r4x5hsm84-perl5.34.0-Any-Moose-aarch64-unknown-linux-gnu-0.27.drv' failed to build
error: 2 dependencies of derivation '/nix/store/sp00gymabw2biy5zvb419azr1pyrjwj0-perl5.34.0-MouseX-NativeTraits-aarch64-unknown-linux-gnu-1.09.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7j0z4bcdqa53n75ppmqrzbh878dgvz0v-perl5.34.0-Pegex-aarch64-unknown-linux-gnu-0.75.drv' failed to build
error: 3 dependencies of derivation '/nix/store/65vs7p7wjiwr4dxa1rwx5d4zxcbm2g3z-perl5.34.0-Inline-C-aarch64-unknown-linux-gnu-0.81.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rs7dy9057ai6jg1dlm6jpznd6lnh2bhk-perl5.34.0-XML-SAX-Expat-aarch64-unknown-linux-gnu-0.51.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wcns0057d7fahwz406fci4bfpfjarqzj-perl5.34.0-XML-Simple-aarch64-unknown-linux-gnu-2.25.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x143qrszv13f83nqnywchz3f8gg5vwzp-perl5.34.0-XML-Descent-aarch64-unknown-linux-gnu-1.04.drv' failed to build
error: 5 dependencies of derivation '/nix/store/1qjac8cq79mafx1ws0nksj57hbrb5184-perl5.34.0-X11-XCB-aarch64-unknown-linux-gnu-0.18.drv' failed to build
error: builder for '/nix/store/g2fhih397cygschbai8ddk4z180adand-ghostscript-aarch64-unknown-linux-gnu-9.53.3.drv' failed with exit code 1;
       last 10 log lines:
       > checking for x86_64-unknown-linux-gnu-cc... no
       > checking for cc... no
       > checking for x86_64-unknown-linux-gnu-cl.exe... no
       > checking for cl.exe... no
       > checking for x86_64-unknown-linux-gnu-clang... no
       > checking for clang... no
       > configure: error: in `/build/ghostscript-9.53.3/auxtmp1411312588':
       > configure: error: no acceptable C compiler found in $PATH
       > See `config.log' for more details
       > configure: error: Recursive call to configure script failed
       For full logs, run 'nix log /nix/store/g2fhih397cygschbai8ddk4z180adand-ghostscript-aarch64-unknown-linux-gnu-9.53.3.drv'.
error: 1 dependencies of derivation '/nix/store/jmw6b2p8xd2480a29bj5l7v0ir7li93g-fonts.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kycgswrjjsw5a1q31mxsq1gajgdz6ich-xvfb-run-aarch64-unknown-linux-gnu.drv' failed to build
error: builder for '/nix/store/c8736gckp9vqmg68ii81n2sva4yjrdg5-graphviz-aarch64-unknown-linux-gnu-2.49.3.drv' failed with exit code 2;
       last 10 log lines:
       > make[5]: Leaving directory '/build/source/cmd/dot'
       > make[4]: *** [Makefile:1230: install-exec-am] Error 2
       > make[4]: Leaving directory '/build/source/cmd/dot'
       > make[3]: *** [Makefile:1167: install-am] Error 2
       > make[3]: Leaving directory '/build/source/cmd/dot'
       > make[2]: *** [Makefile:584: install-recursive] Error 1
       > make[2]: Leaving directory '/build/source/cmd'
       > make[1]: *** [Makefile:831: install-recursive] Error 1
       > make[1]: Leaving directory '/build/source'
       > make: *** [Makefile:1140: install] Error 2
       For full logs, run 'nix log /nix/store/c8736gckp9vqmg68ii81n2sva4yjrdg5-graphviz-aarch64-unknown-linux-gnu-2.49.3.drv'.
error: 6 dependencies of derivation '/nix/store/50n1kbqrzl2ilqg816ny8m6rzh4mb3pc-i3-aarch64-unknown-linux-gnu-4.20.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4ygzd2c2x0b30dw3hc850z5rs64g1p4b-itstool-aarch64-unknown-linux-gnu-2.0.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1xl5rswxmllyrgs1g1ny1ydyyw0mxxr6-docbook2X-aarch64-unknown-linux-gnu-0.8.8.drv' failed to build
error: build of '/nix/store/1qjac8cq79mafx1ws0nksj57hbrb5184-perl5.34.0-X11-XCB-aarch64-unknown-linux-gnu-0.18.drv', '/nix/store/1xl5rswxmllyrgs1g1ny1ydyyw0mxxr6-docbook2X-aarch64-unknown-linux-gnu-0.8.8.drv', '/n
ix/store/4ygzd2c2x0b30dw3hc850z5rs64g1p4b-itstool-aarch64-unknown-linux-gnu-2.0.6.drv', '/nix/store/50n1kbqrzl2ilqg816ny8m6rzh4mb3pc-i3-aarch64-unknown-linux-gnu-4.20.drv', '/nix/store/c8736gckp9vqmg68ii81n2sva4yj
rdg5-graphviz-aarch64-unknown-linux-gnu-2.49.3.drv', '/nix/store/g2fhih397cygschbai8ddk4z180adand-ghostscript-aarch64-unknown-linux-gnu-9.53.3.drv' failed
```

graphviz
```
(cd /nix/store/gv1m8hbs5lwsq1f38gyzjldwcjsa2cgp-graphviz-aarch64-unknown-linux-gnu-2.49.3/bin; if test -x dot; then for i in neato twopi fdp circo osage patchwork sfdp; do rm -f $i; ln -s dot $i; done; fi;)
if test "x" = "x"; then if test -x /nix/store/gv1m8hbs5lwsq1f38gyzjldwcjsa2cgp-graphviz-aarch64-unknown-linux-gnu-2.49.3/bin/dot; then if test -x /sbin/ldconfig; then /sbin/ldconfig 2>/dev/null; fi; cd /nix/store>
/nix/store/mvybrwylvigp7ll290z5v5dc7g6fa4v8-bash-5.1-p8/bin/bash: line 1: ./dot: cannot execute binary file: Exec format error
```
