From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Thu, 04 Nov 2021 19:30:05 +0000
Message-ID: <142602.c961352852@nixpkgs.nixlore.dev>
In-Reply-To: <142602@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#issuecomment-961352852
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failures of 
```
nix build .#pkgsCross.aarch64-multiplatform.git .#pkgsCross.aarch64-multiplatform.i3 .#pkgsCross.aarch64-multiplatform.sway .#pkgsCross.aarch64-multiplatform.dconf .#pkgsCross.aarch64-multiplatform.gdk-pixbuf .#pkgsCross.aarch64-multiplatform.libgudev .#pkgsCross.aarch64-multiplatform.libnotify .#pkgsCross.aarch64-multiplatform.librsvg .#pkgsCross.aarch64-multiplatform.pango .#pkgsCross.aarch64-multiplatform.wayland .#pkgsCross.aarch64-multiplatform.python3Packages.xpybutil .#pkgsCross.aarch64-multiplatform.gi-docgen .#pkgsCross.aarch64-multiplatform.autogen .#pkgsCross.aarch64-multiplatform.help2man .#pkgsCross.aarch64-multiplatform.itstool .#pkgsCross.aarch64-multiplatform.ghostscript .#pkgsCross.aarch64-multiplatform.libapparmor .#pkgsCross.aarch64-multiplatform.pax-utils .#pkgsCross.aarch64-multiplatform.pulseaudio .#pkgsCross.aarch64-multiplatform.xcbutilxrm .#pkgsCross.aarch64-multiplatform.graphviz .#pkgsCross.aarch64-multiplatform.groff .#pkgsCross.aarch64-multiplatform.opensp .#pkgsCross.aarch64-multiplatform.docbook2x .#pkgsCross.aarch64-multiplatform.perlPackages.X11XCB
```

with this pr
```
[artturin@nixos:~/nixpkgs]$ nix build .#pkgsCross.aarch64-multiplatform.git .#pkgsCross.aarch64-multiplatform.i3 .#pkgsCross.aarch64-multiplatform.sway .#pkgsCross.aarch64-multiplatform.dconf .#pkgsCross.aarch64-m
ultiplatform.gdk-pixbuf .#pkgsCross.aarch64-multiplatform.libgudev .#pkgsCross.aarch64-multiplatform.libnotify .#pkgsCross.aarch64-multiplatform.librsvg .#pkgsCross.aarch64-multiplatform.pango .#pkgsCross.aarch64-
multiplatform.wayland .#pkgsCross.aarch64-multiplatform.python3Packages.xpybutil .#pkgsCross.aarch64-multiplatform.gi-docgen .#pkgsCross.aarch64-multiplatform.autogen .#pkgsCross.aarch64-multiplatform.help2man .#p
kgsCross.aarch64-multiplatform.itstool .#pkgsCross.aarch64-multiplatform.ghostscript .#pkgsCross.aarch64-multiplatform.libapparmor .#pkgsCross.aarch64-multiplatform.pax-utils .#pkgsCross.aarch64-multiplatform.puls
eaudio .#pkgsCross.aarch64-multiplatform.xcbutilxrm .#pkgsCross.aarch64-multiplatform.graphviz .#pkgsCross.aarch64-multiplatform.groff .#pkgsCross.aarch64-multiplatform.opensp .#pkgsCross.aarch64-multiplatform.doc
book2x .#pkgsCross.aarch64-multiplatform.perlPackages.X11XCB --keep-going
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
error: 1 dependencies of derivation '/nix/store/2a7byqvyalqk1yzvpbqrl02dv0hgvsvv-perl5.34.0-Data-OptList-aarch64-unknown-linux-gnu-0.110.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mr3fvzs76x3fxms42ydpnbrrfmi2fj6q-perl5.34.0-Sub-Exporter-aarch64-unknown-linux-gnu-0.987.drv' failed to build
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
error: 1 dependencies of derivation '/nix/store/5j466p349h31ph15as0ibrd38jg9c5dv-perl5.34.0-Test-File-aarch64-unknown-linux-gnu-1.443.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v65awrcqfj6xbdbr0lz9b09y4r3l3lkd-perl5.34.0-File-Copy-Recursive-aarch64-unknown-linux-gnu-0.45.drv' failed to build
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
error: 1 dependencies of derivation '/nix/store/9v149aj44k29h8si1zhv160vlljck21z-perl5.34.0-Cwd-Guard-aarch64-unknown-linux-gnu-0.05.drv' failed to build
error: 2 dependencies of derivation '/nix/store/pivda72qf57n90zb4dcxaab8b9yn2gjl-perl5.34.0-Module-Build-Tiny-aarch64-unknown-linux-gnu-0.039.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2wvravvh731cfrff391iyi5knf081blg-perl5.34.0-Module-Runtime-aarch64-unknown-linux-gnu-0.016.drv' failed to build
error: 1 dependencies of derivation '/nix/store/23qazc8hycywcqnxw2kkfm95z44brqhd-perl5.34.0-Parse-RecDescent-aarch64-unknown-linux-gnu-1.967015.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p9q8ij2r15j5l9vvr2ada0jyzwynpx0w-perl5.34.0-Tie-IxHash-aarch64-unknown-linux-gnu-1.23.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x143qrszv13f83nqnywchz3f8gg5vwzp-perl5.34.0-XML-Descent-aarch64-unknown-linux-gnu-1.04.drv' failed to build
error: 2 dependencies of derivation '/nix/store/ai8jm73sikgihd6gkdrcqc2bx0jd3v8p-perl5.34.0-Devel-CheckCompiler-aarch64-unknown-linux-gnu-0.07.drv' failed to build
error: 1 dependencies of derivation '/nix/store/88asqca7s7wklii3ixlk2gdqk22an3pw-perl5.34.0-Dist-CheckConflicts-aarch64-unknown-linux-gnu-0.11.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zpv6swakdzx1yiicysbjy6yw0jf78ilj-perl5.34.0-Module-Implementation-aarch64-unknown-linux-gnu-0.09.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sk72ipir1kagd14wa8hd9lm0n5y675c4-perl5.34.0-Moo-aarch64-unknown-linux-gnu-2.004004.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7j0z4bcdqa53n75ppmqrzbh878dgvz0v-perl5.34.0-Pegex-aarch64-unknown-linux-gnu-0.75.drv' failed to build
error: 2 dependencies of derivation '/nix/store/zq2py3rsa4h1dciwpscps5bj4x6mwhfn-perl5.34.0-Readonly-aarch64-unknown-linux-gnu-2.05.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zjry1hff0p1vwcp3j3lypg9ha62356ba-perl5.34.0-B-Hooks-EndOfScope-aarch64-unknown-linux-gnu-0.24.drv' failed to build
error: 2 dependencies of derivation '/nix/store/9yr15c99ilvpyrffs1yhxqvnh36l8gfl-perl5.34.0-IPC-Run-aarch64-unknown-linux-gnu-20200505.0.drv' failed to build
error: 3 dependencies of derivation '/nix/store/65vs7p7wjiwr4dxa1rwx5d4zxcbm2g3z-perl5.34.0-Inline-C-aarch64-unknown-linux-gnu-0.81.drv' failed to build
error: 3 dependencies of derivation '/nix/store/r3lxkb9ifvlivpg7n23fwx3827jzpwmi-perl5.34.0-Module-Build-XSUtil-aarch64-unknown-linux-gnu-0.19.drv' failed to build
error: 1 dependencies of derivation '/nix/store/77g82l4lnsnc073npvzx2hgrla2nvhrl-perl5.34.0-Module-Runtime-Conflicts-aarch64-unknown-linux-gnu-0.003.drv' failed to build
error: 2 dependencies of derivation '/nix/store/py6z71mgmlwcp0asv85j4b0lpr1vwkzh-perl5.34.0-Package-Stash-aarch64-unknown-linux-gnu-0.39.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dw849nxlamnxb6xix9xadxd20hraapjr-perl5.34.0-B-C-aarch64-unknown-linux-gnu-1.57.drv' failed to build
error: 2 dependencies of derivation '/nix/store/z23w7yjkh94mzqxqgmy2qs3vyb7pygkj-perl5.34.0-Class-Load-aarch64-unknown-linux-gnu-0.25.drv' failed to build
error: 1 dependencies of derivation '/nix/store/czr4d59vfbxya7x8ywynq4nz48mmlxja-perl5.34.0-Devel-OverloadInfo-aarch64-unknown-linux-gnu-0.005.drv' failed to build
error: 3 dependencies of derivation '/nix/store/5nia7gs8cbc80j4iy2p04fxrvbbk588p-perl5.34.0-Mouse-aarch64-unknown-linux-gnu-2.5.10.drv' failed to build
error: 2 dependencies of derivation '/nix/store/m00ycjxlim8d4942x6cgix44zwhp0dn8-perl5.34.0-namespace-clean-aarch64-unknown-linux-gnu-0.27.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qcwbbz2xkb8nzyb9x7bfnzrjrxl20apk-perl5.34.0-Class-Load-XS-aarch64-unknown-linux-gnu-0.10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5xzqqyx3rvk4w5424pjckkw2civ26hrw-perl5.34.0-Sub-Name-aarch64-unknown-linux-gnu-0.26.drv' failed to build
error: 5 dependencies of derivation '/nix/store/88a9ay7xg7xbhhngf6fzn752ndsji5yv-perl5.34.0-Test-CleanNamespaces-aarch64-unknown-linux-gnu-0.24.drv' failed to build
error: 3 dependencies of derivation '/nix/store/wkcahnlqaxsr4k2i1c7fnbzx3w36ynkf-perl5.34.0-Package-DeprecationManager-aarch64-unknown-linux-gnu-0.17.drv' failed to build
error: 7 dependencies of derivation '/nix/store/dwdchivl62xqgj8qsra0ddvxnlclbb63-perl5.34.0-Moose-aarch64-unknown-linux-gnu-2.2013.drv' failed to build
error: 2 dependencies of derivation '/nix/store/53bysw158ydp3fgjx2n8si7r4x5hsm84-perl5.34.0-Any-Moose-aarch64-unknown-linux-gnu-0.27.drv' failed to build
error: 2 dependencies of derivation '/nix/store/sp00gymabw2biy5zvb419azr1pyrjwj0-perl5.34.0-MouseX-NativeTraits-aarch64-unknown-linux-gnu-1.09.drv' failed to build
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
error: 1 dependencies of derivation '/nix/store/rs7dy9057ai6jg1dlm6jpznd6lnh2bhk-perl5.34.0-XML-SAX-Expat-aarch64-unknown-linux-gnu-0.51.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wcns0057d7fahwz406fci4bfpfjarqzj-perl5.34.0-XML-Simple-aarch64-unknown-linux-gnu-2.25.drv' failed to build
error: 4 dependencies of derivation '/nix/store/ahh0qmfma6rp2aqmph7yg5hvvg6msb5l-perl5.34.0-X11-XCB-aarch64-unknown-linux-gnu-0.18.drv' failed to build
error: builder for '/nix/store/dalqkf1mlg2sp0b78jq2ic52rc7wx2g4-libxml2-aarch64-unknown-linux-gnu-2.9.12.drv' failed with exit code 1;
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
       For full logs, run 'nix log /nix/store/dalqkf1mlg2sp0b78jq2ic52rc7wx2g4-libxml2-aarch64-unknown-linux-gnu-2.9.12.drv'.
error: builder for '/nix/store/xfyxgr3xqd68ac3ib90p2k9d2qi75p4d-llvm-aarch64-unknown-linux-gnu-13.0.0.drv' failed with exit code 2;
       last 10 log lines:
       > [ 25%] Built target LLVMHexagonDesc
       > [ 25%] Linking CXX static library ../../../libLLVMAArch64Desc.a
       > [ 25%] Built target LLVMAArch64Desc
       > [ 25%] Linking CXX static library ../../../libLLVMARMDesc.a
       > [ 25%] Built target LLVMARMDesc
       > [ 25%] Linking CXX static library ../../../libLLVMNVPTXDesc.a
       > [ 25%] Built target LLVMNVPTXDesc
       > [ 25%] Linking CXX static library ../../libLLVMMCParser.a
       > [ 25%] Built target LLVMMCParser
       > make: *** [Makefile:156: all] Error 2
       For full logs, run 'nix log /nix/store/xfyxgr3xqd68ac3ib90p2k9d2qi75p4d-llvm-aarch64-unknown-linux-gnu-13.0.0.drv'.
error: 1 dependencies of derivation '/nix/store/ispxk77rs0dal6krscang15rbl6wd7h2-mesa-aarch64-unknown-linux-gnu-21.2.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lmxpd1zkfli57yc8607v2fz81miz9f7j-egl-wayland-aarch64-unknown-linux-gnu-1.1.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zx2dfgs7x41y0r1s59rpczn4z3gbh7vl-xorg-server-aarch64-unknown-linux-gnu-1.20.13.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a4ljg69xqbha9swxblp0xl71lam8pa0a-xvfb-run-aarch64-unknown-linux-gnu.drv' failed to build
error: 2 dependencies of derivation '/nix/store/lfhqd5fsvhps4yj0d4sf299yfl29araw-xwayland-aarch64-unknown-linux-gnu-21.1.2.drv' failed to build
error: 2 dependencies of derivation '/nix/store/m3hhscsjmr98wr6x4i629s3dwfc4mppv-wlroots-aarch64-unknown-linux-gnu-0.14.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0qhdr6a90w3zq3p9c5vys7ck41dkc46r-sway-unwrapped-aarch64-unknown-linux-gnu-1.6.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/brwm35agpg4vmvkagq2jhgrggmx6di19-sway.drv' failed to build
error: builder for '/nix/store/fpcz1fa895mn36ss0ri6lb74w56qg6ib-graphviz-aarch64-unknown-linux-gnu-2.49.3.drv' failed with exit code 2;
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
       For full logs, run 'nix log /nix/store/fpcz1fa895mn36ss0ri6lb74w56qg6ib-graphviz-aarch64-unknown-linux-gnu-2.49.3.drv'.
error: 6 dependencies of derivation '/nix/store/4niak90kfmqqb3h2mn7vjlmffy9zkkxi-i3-aarch64-unknown-linux-gnu-4.20.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pliicv07rdlnsiagfpdrz8dyy5lr6pxh-itstool-aarch64-unknown-linux-gnu-2.0.6.drv' failed to build
error: 2 dependencies of derivation '/nix/store/n7wlvd8h2mi5ywdsdd7lz91l7y1bss64-sway-1.6.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rlinrfnzgnq5vv6r9k980y8zd7w1zq8k-docbook2X-aarch64-unknown-linux-gnu-0.8.8.drv' failed to build
error: build of '/nix/store/4niak90kfmqqb3h2mn7vjlmffy9zkkxi-i3-aarch64-unknown-linux-gnu-4.20.drv', '/nix/store/ahh0qmfma6rp2aqmph7yg5hvvg6msb5l-perl5.34.0-X11-XCB-aarch64-unknown-linux-gnu-0.18.drv', '/nix/store
/fpcz1fa895mn36ss0ri6lb74w56qg6ib-graphviz-aarch64-unknown-linux-gnu-2.49.3.drv', '/nix/store/n7wlvd8h2mi5ywdsdd7lz91l7y1bss64-sway-1.6.1.drv', '/nix/store/pliicv07rdlnsiagfpdrz8dyy5lr6pxh-itstool-aarch64-unknown-
linux-gnu-2.0.6.drv', '/nix/store/rlinrfnzgnq5vv6r9k980y8zd7w1zq8k-docbook2X-aarch64-unknown-linux-gnu-0.8.8.drv' failed
```

staging without this pr
```
[artturin@nixos:~/nixpkgs2]$ nix build .#pkgsCross.aarch64-multiplatform.git .#pkgsCross.aarch64-multiplatform.i3 .#pkgsCross.aarch64-multiplatform.sway .#pkgsCross.aarch64-multiplatform.dconf .#pkgsCross.aarch64-
multiplatform.gdk-pixbuf .#pkgsCross.aarch64-multiplatform.libgudev .#pkgsCross.aarch64-multiplatform.libnotify .#pkgsCross.aarch64-multiplatform.librsvg .#pkgsCross.aarch64-multiplatform.pango .#pkgsCross.aarch64
-multiplatform.wayland .#pkgsCross.aarch64-multiplatform.python3Packages.xpybutil .#pkgsCross.aarch64-multiplatform.gi-docgen .#pkgsCross.aarch64-multiplatform.autogen .#pkgsCross.aarch64-multiplatform.help2man .#
pkgsCross.aarch64-multiplatform.itstool .#pkgsCross.aarch64-multiplatform.ghostscript .#pkgsCross.aarch64-multiplatform.libapparmor .#pkgsCross.aarch64-multiplatform.pax-utils .#pkgsCross.aarch64-multiplatform.pul
seaudio .#pkgsCross.aarch64-multiplatform.xcbutilxrm .#pkgsCross.aarch64-multiplatform.graphviz .#pkgsCross.aarch64-multiplatform.groff .#pkgsCross.aarch64-multiplatform.opensp .#pkgsCross.aarch64-multiplatform.do
cbook2x .#pkgsCross.aarch64-multiplatform.perlPackages.X11XCB
error: builder for '/nix/store/i0r55bcgjixzwnk50qyl9cp37krngcf0-xcb-util-xrm-aarch64-unknown-linux-gnu-1.3.drv' failed with exit code 1;
       last 10 log lines:
       > configure: error: Package requirements (x11) were not met:
       >
       > No package 'x11' found
       >
       > Consider adjusting the PKG_CONFIG_PATH environment variable if you
       > installed software in a non-standard prefix.
       >
       > Alternatively, you may set the environment variables XLIB_CFLAGS
       > and XLIB_LIBS to avoid the need to call pkg-config.
       > See the pkg-config man page for more details.
       For full logs, run 'nix log /nix/store/i0r55bcgjixzwnk50qyl9cp37krngcf0-xcb-util-xrm-aarch64-unknown-linux-gnu-1.3.drv'.
error (ignored): error: cannot unlink '/tmp/nix-build-openssl-aarch64-unknown-linux-gnu-1.1.1l.drv-0/openssl-1.1.1l/crypto': Directory not empty
error (ignored): error: cannot unlink '/tmp/nix-build-bash-interactive-5.1-p8-aarch64-unknown-linux-gnu.drv-0/bash-5.1': Directory not empty
error (ignored): error: cannot unlink '/tmp/nix-build-guile-aarch64-unknown-linux-gnu-2.2.7.drv-0/guile-2.2.7': Directory not empty
error: build of '/nix/store/13zmg3z1qpiqkkkw6jcqqlbg7mmdcllw-gdk-pixbuf-aarch64-unknown-linux-gnu-2.42.6.drv', '/nix/store/2jx41s57zzf49slfaajq92gw5z6r26cl-python3.9-xpybutil-0.0.6-aarch64-unknown-linux-gnu.drv',
'/nix/store/3abn76ppdw6hdxm0ygn7wn85cabpjc0r-perl5.34.0-X11-XCB-aarch64-unknown-linux-gnu-0.18.drv', '/nix/store/3k27bnrs8fj0kmyjqjxy5s5yww6nhpz1-i3-aarch64-unknown-linux-gnu-4.20.drv', '/nix/store/4iql2nny3ah4z4x
c545gzgmwzfpf6v2l-pango-aarch64-unknown-linux-gnu-1.48.10.drv', '/nix/store/5aj1vlamz4xkxaj0sdbypzp5pvd64zkw-help2man-aarch64-unknown-linux-gnu-1.48.5.drv', '/nix/store/6l8g8pynnxppgqalj6s4h7vr3g69k4ad-docbook2X-a
arch64-unknown-linux-gnu-0.8.8.drv', '/nix/store/75ksmy2mbvhfr8xq42vhs9r26g2gpi5d-groff-aarch64-unknown-linux-gnu-1.22.4.drv', '/nix/store/87sqvkkj3iz4a0x2wd7qh3hxvfnci4b2-opensp-aarch64-unknown-linux-gnu-1.5.2.dr
v', '/nix/store/8lngkfpdg14wkygp2x3k4dls0xy8ikma-ghostscript-aarch64-unknown-linux-gnu-9.53.3.drv', '/nix/store/9rfcqwq230pla3rggqkp0rss4rcjrm6i-sway-1.6.1.drv', '/nix/store/b26r1mf5dnlydwz5mksfxp9lsd1x7xxh-itstoo
l-aarch64-unknown-linux-gnu-2.0.6.drv', '/nix/store/bdgs8v8kf4amlr3y53kn0jyafz4s822b-librsvg-aarch64-unknown-linux-gnu-2.52.3.drv', '/nix/store/bipfn089svbfi9i810ik46lrqdy77nf9-autogen-aarch64-unknown-linux-gnu-5.
18.16.drv', '/nix/store/cg63qiag3p3ylg18k0gvv31hm1fzmisp-libnotify-aarch64-unknown-linux-gnu-0.7.9.drv', '/nix/store/d6gb9adqy5jk0wi1ch9whw81jmb0n465-git-aarch64-unknown-linux-gnu-2.33.1.drv', '/nix/store/i0r55bcg
jixzwnk50qyl9cp37krngcf0-xcb-util-xrm-aarch64-unknown-linux-gnu-1.3.drv', '/nix/store/jrdqld3blvbkk3hvvfhv56db53vg86xn-gi-docgen-2021.8-aarch64-unknown-linux-gnu.drv', '/nix/store/mli5d8l9pbb4j52kc2dsrwg55zsv9244-
pulseaudio-14.2-aarch64-unknown-linux-gnu.drv', '/nix/store/sykk8rcaywgly2gvf33ywd25zr2l5gax-dconf-aarch64-unknown-linux-gnu-0.40.0.drv', '/nix/store/wgklacn0fjrrwj2mig93q462y379irc4-graphviz-aarch64-unknown-linux
-gnu-2.49.3.drv', '/nix/store/yx88aj4jvg88xbcwmp2csigp40d57nym-libgudev-aarch64-unknown-linux-gnu-237.drv' failed

[artturin@nixos:~/nixpkgs2]$ nix build .#pkgsCross.aarch64-multiplatform.git .#pkgsCross.aarch64-multiplatform.i3 .#pkgsCross.aarch64-multiplatform.sway .#pkgsCross.aarch64-multiplatform.dconf .#pkgsCross.aarch64-
multiplatform.gdk-pixbuf .#pkgsCross.aarch64-multiplatform.libgudev .#pkgsCross.aarch64-multiplatform.libnotify .#pkgsCross.aarch64-multiplatform.librsvg .#pkgsCross.aarch64-multiplatform.pango .#pkgsCross.aarch64
-multiplatform.wayland .#pkgsCross.aarch64-multiplatform.python3Packages.xpybutil .#pkgsCross.aarch64-multiplatform.gi-docgen .#pkgsCross.aarch64-multiplatform.autogen .#pkgsCross.aarch64-multiplatform.help2man .#
pkgsCross.aarch64-multiplatform.itstool .#pkgsCross.aarch64-multiplatform.ghostscript .#pkgsCross.aarch64-multiplatform.libapparmor .#pkgsCross.aarch64-multiplatform.pax-utils .#pkgsCross.aarch64-multiplatform.pul
seaudio .#pkgsCross.aarch64-multiplatform.xcbutilxrm .#pkgsCross.aarch64-multiplatform.graphviz .#pkgsCross.aarch64-multiplatform.groff .#pkgsCross.aarch64-multiplatform.opensp .#pkgsCross.aarch64-multiplatform.do
cbook2x .#pkgsCross^Carch64-multiplatform.perlPackages.X11XCB

[artturin@nixos:~/nixpkgs2]$ bash

[artturin@nixos:~/nixpkgs2]$ nix^Cop

[artturin@nixos:~/nixpkgs2]$ nix bu^Cd .#ncompress

[artturin@nixos:~/nixpkgs2]$ nix build .#pkgsCross.aarch64-multiplatform.git .#pkgsCross.aarch64-multiplatform.i3 .#pkgsCross.aarch64-multiplatform.sway .#pkgsCross.aarch64-multiplatform.dconf .#pkgsCross.aarch64-
multiplatform.gdk-pixbuf .#pkgsCross.aarch64-multiplatform.libgudev .#pkgsCross.aarch64-multiplatform.libnotify .#pkgsCross.aarch64-multiplatform.librsvg .#pkgsCross.aarch64-multiplatform.pango .#pkgsCross.aarch64
-multiplatform.wayland .#pkgsCross.aarch64-multiplatform.python3Packages.xpybutil .#pkgsCross.aarch64-multiplatform.gi-docgen .#pkgsCross.aarch64-multiplatform.autogen .#pkgsCross.aarch64-multiplatform.help2man .#
pkgsCross.aarch64-multiplatform.itstool .#pkgsCross.aarch64-multiplatform.ghostscript .#pkgsCross.aarch64-multiplatform.libapparmor .#pkgsCross.aarch64-multiplatform.pax-utils .#pkgsCross.aarch64-multiplatform.pul
seaudio .#pkgsCross.aarch64-multiplatform.xcbutilxrm .#pkgsCross.aarch64-multiplatform.graphviz .#pkgsCross.aarch64-multiplatform.groff .#pkgsCross.aarch64-multiplatform.opensp .#pkgsCross.aarch64-multiplatform.do
cbook2x .#pkgsCross.aarch64-multiplatform.perlPackages.X11XCB --keep-going
error: builder for '/nix/store/i0r55bcgjixzwnk50qyl9cp37krngcf0-xcb-util-xrm-aarch64-unknown-linux-gnu-1.3.drv' failed with exit code 1;
       last 10 log lines:
       > configure: error: Package requirements (x11) were not met:
       >
       > No package 'x11' found
       >
       > Consider adjusting the PKG_CONFIG_PATH environment variable if you
       > installed software in a non-standard prefix.
       >
       > Alternatively, you may set the environment variables XLIB_CFLAGS
       > and XLIB_LIBS to avoid the need to call pkg-config.
       > See the pkg-config man page for more details.
       For full logs, run 'nix log /nix/store/i0r55bcgjixzwnk50qyl9cp37krngcf0-xcb-util-xrm-aarch64-unknown-linux-gnu-1.3.drv'.
error: builder for '/nix/store/lps3sq1dx1dm6pnniqhgmqm08x7jb6kq-libxml2-aarch64-unknown-linux-gnu-2.9.12.drv' failed with exit code 1;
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
       For full logs, run 'nix log /nix/store/lps3sq1dx1dm6pnniqhgmqm08x7jb6kq-libxml2-aarch64-unknown-linux-gnu-2.9.12.drv'.
error: builder for '/nix/store/fm3wjdivn08awkg7g3bmgf47h56ls96s-llvm-aarch64-unknown-linux-gnu-13.0.0.drv' failed with exit code 2;
       last 10 log lines:
       > [ 26%] Built target LLVMARMAsmParser
       > [ 26%] Linking CXX static library ../libLLVMProfileData.a
       > [ 26%] Built target LLVMProfileData
       > [ 26%] Linking CXX static library ../../libLLVMBitReader.a
       > [ 26%] Built target LLVMBitReader
       > [ 26%] Linking CXX static library ../libLLVMAsmParser.a
       > [ 26%] Built target LLVMAsmParser
       > [ 26%] Linking CXX static library ../../../libLLVMARMDisassembler.a
       > [ 26%] Built target LLVMARMDisassembler
       > make: *** [Makefile:156: all] Error 2
       For full logs, run 'nix log /nix/store/fm3wjdivn08awkg7g3bmgf47h56ls96s-llvm-aarch64-unknown-linux-gnu-13.0.0.drv'.
error: builder for '/nix/store/ychiya8x3vwi3arbar4pnwm10y1mwj7m-perl5.34.0-ExtUtils-PkgConfig-aarch64-unknown-linux-gnu-1.16.drv' failed with exit code 2;
       last 10 log lines:
       > *** ExtUtils::PkgConfig requires the pkg-config utility, but it doesn't
       > *** seem to be in your PATH.  Is it correctly installed?
       > ***  PATH=/nix/store/nyriw635dyzzwkfi23rn3s3ycib68vs6-aarch64-unknown-linux-gnu-pkg-config-wrapper-0.29.2/bin:/nix/store/2yv52007mlql4rgqhb8c0qfx8ks7jj5q-perl-5.34.0-aarch64-unknown-linux-gnu-mini/bin:/ni
x/store/6km12l18yva605hln3lvzlm3fy6grpxn-patchelf-0.13/bin:/nix/store/qby3a3qkwxyv0hpaskjrdvy07231jzqy-aarch64-unknown-linux-gnu-stage-final-gcc-debug-wrapper-9.3.0/bin:/nix/store/wbrvl59hrn7dvxij4bflcwvk8sppi27z-
aarch64-unknown-linux-gnu-stage-final-gcc-debug-9.3.0/bin:/nix/store/a52384xddx6akdsn4mf2p3rfva2knw36-glibc-aarch64-unknown-linux-gnu-2.33-56-bin/bin:/nix/store/bsrgnkr07kbdsrxs4fcvdkb0zbqksfdv-coreutils-9.0/bin:/
nix/store/78h8k2skijdmpzvs4vg1xpbk2xvwb47w-aarch64-unknown-linux-gnu-binutils-wrapper-2.35.2/bin:/nix/store/drc7lp6j615lbfnzr2dw515r6l5ph0xd-aarch64-unknown-linux-gnu-binutils-2.35.2/bin:/nix/store/bsrgnkr07kbdsrx
s4fcvdkb0zbqksfdv-coreutils-9.0/bin:/nix/store/xhmlmdlg5rn3v3g1cbzn36012vg3hm7d-findutils-4.8.0/bin:/nix/store/1pd6qkib7k0lzjpj6njw34yiwnahmqx6-diffutils-3.8/bin:/nix/store/220vwl17jy619jfrmifarw09sgfdkvr9-gnused-
4.8/bin:/nix/store/iz7g111rvlqwjsr8qlpnb3p5y44ji3kp-gnugrep-3.7/bin:/nix/store/6ra5axpjrr2hpxy38hpi72ypsvdkck6b-gawk-5.1.0/bin:/nix/store/1v0ryqy409fiwjgj0186v74clp44l04r-gnutar-1.34/bin:/nix/store/3wnpm1fywyx9zm8
nprpjamv9pzlpmqsh-gzip-1.11/bin:/nix/store/8xgzkamh1ddq32bp57lbapqk7n2g4nlc-bzip2-1.0.6.0.2-bin/bin:/nix/store/4nglb8ijrs1ggzlr6gd4andq3fch64qs-gnumake-4.3/bin:/nix/store/svxmj4xahyjqq4lciisvgi1fwl5bxpdd-bash-5.1-
p8/bin:/nix/store/w2i26gi268cnkyssf07w3r0bl290l0ic-patch-2.7.6/bin:/nix/store/nzvv68gqd1yhz2mr6pvynip8q1bxd1pr-xz-5.2.5-bin/bin
       > ***
       > no configure script, doing nothing
       > building
       > no Makefile, doing nothing
       > installing
       > install flags: SHELL=/nix/store/svxmj4xahyjqq4lciisvgi1fwl5bxpdd-bash-5.1-p8/bin/bash pkgconfigdir=/nix/store/sjqykgnm0c3nb6rkw9sfk5s83dqi5ys2-perl5.34.0-ExtUtils-PkgConfig-aarch64-unknown-linux-gnu-1.16/
lib/pkgconfig m4datadir=/nix/store/sjqykgnm0c3nb6rkw9sfk5s83dqi5ys2-perl5.34.0-ExtUtils-PkgConfig-aarch64-unknown-linux-gnu-1.16/share/aclocal aclocaldir=/nix/store/sjqykgnm0c3nb6rkw9sfk5s83dqi5ys2-perl5.34.0-ExtU
tils-PkgConfig-aarch64-unknown-linux-gnu-1.16/share/aclocal install
       > make: *** No rule to make target 'install'.  Stop.
       For full logs, run 'nix log /nix/store/ychiya8x3vwi3arbar4pnwm10y1mwj7m-perl5.34.0-ExtUtils-PkgConfig-aarch64-unknown-linux-gnu-1.16.drv'.
error: builder for '/nix/store/sns5dpmwy7vi9phnj32zd1fvh6qdcsa4-perl5.34.0-IO-Tty-aarch64-unknown-linux-gnu-1.15.drv' failed with exit code 255;
       last 10 log lines:
       >   dynamic loading or has the IO module statically linked into it.)
       >  at /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Handle.pm line 268.
       > Compilation failed in require at /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Handle.pm line 268.
       > BEGIN failed--compilation aborted at /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Handle.pm line 268.
       > Compilation failed in require at /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Seekable.pm line 100.
       > BEGIN failed--compilation aborted at /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Seekable.pm line 100.
       > Compilation failed in require at /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/File.pm line 132.
       > BEGIN failed--compilation aborted at /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/File.pm line 132.
       > Compilation failed in require at Makefile.PL line 10.
       > BEGIN failed--compilation aborted at Makefile.PL line 10.
       For full logs, run 'nix log /nix/store/sns5dpmwy7vi9phnj32zd1fvh6qdcsa4-perl5.34.0-IO-Tty-aarch64-unknown-linux-gnu-1.15.drv'.
error: builder for '/nix/store/iar99k4dssjzax1ymy64wrjj5qy09v31-perl5.34.0-Module-Build-aarch64-unknown-linux-gnu-0.4231.drv' failed with exit code 2;
       last 10 log lines:
       > inc_bundling_support....disabled
       >   requires:
       >     ! inc::latest is not installed
       >
       > ERRORS/WARNINGS FOUND IN PREREQUISITES.  You may wish to install the versions
       > of the modules indicated above before proceeding with this installation
       >
       > Attempt to reload Scalar/Util.pm aborted.
       > Compilation failed in require at /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/Data/Dumper.pm line 314.
       > Couldn't run Build.PL: No such file or directory at lib/Module/Build/Compat.pm line 341.
       For full logs, run 'nix log /nix/store/iar99k4dssjzax1ymy64wrjj5qy09v31-perl5.34.0-Module-Build-aarch64-unknown-linux-gnu-0.4231.drv'.
error: builder for '/nix/store/kywxx1hz04q5vg6iz2v5rri30d42nni2-perl5.34.0-Params-Util-aarch64-unknown-linux-gnu-1.102.drv' failed with exit code 255;
       last 10 log lines:
       > BEGIN failed--compilation aborted at /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Handle.pm line 268.
       > Compilation failed in require at /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Seekable.pm line 100.
       > BEGIN failed--compilation aborted at /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Seekable.pm line 100.
       > Compilation failed in require at /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/File.pm line 132.
       > BEGIN failed--compilation aborted at /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/File.pm line 132.
       > Compilation failed in require at inc/latest/private.pm line 10.
       > BEGIN failed--compilation aborted at inc/latest/private.pm line 10.
       > Compilation failed in require at inc/latest.pm line 5.
       > Compilation failed in require at Makefile.PL line 16.
       > BEGIN failed--compilation aborted at Makefile.PL line 16.
       For full logs, run 'nix log /nix/store/kywxx1hz04q5vg6iz2v5rri30d42nni2-perl5.34.0-Params-Util-aarch64-unknown-linux-gnu-1.102.drv'.
error: builder for '/nix/store/wc2kyscvapyzndzf1hx6kwcab6ip3kdc-perl5.34.0-Test-LeakTrace-aarch64-unknown-linux-gnu-0.16.drv' failed with exit code 255;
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
       For full logs, run 'nix log /nix/store/wc2kyscvapyzndzf1hx6kwcab6ip3kdc-perl5.34.0-Test-LeakTrace-aarch64-unknown-linux-gnu-0.16.drv'.
error: 1 dependencies of derivation '/nix/store/wjqpw3lrkmyvw08j5nfd4y5yvbgnz6p7-perl5.34.0-Module-Runtime-aarch64-unknown-linux-gnu-0.016.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lcpw5qbzaraym7a0hf4fvrp1nn6h65i9-perl5.34.0-Parse-RecDescent-aarch64-unknown-linux-gnu-1.967015.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4fkgbr0bpyg6rw51mamjpc9b3d9n484m-perl5.34.0-Tie-IxHash-aarch64-unknown-linux-gnu-1.23.drv' failed to build
error: builder for '/nix/store/jzbjq5jhwkqkp1znxm05l91si5q219a4-perl5.34.0-Test-utf8-aarch64-unknown-linux-gnu-1.02.drv' failed with exit code 255;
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
       For full logs, run 'nix log /nix/store/jzbjq5jhwkqkp1znxm05l91si5q219a4-perl5.34.0-Test-utf8-aarch64-unknown-linux-gnu-1.02.drv'.
error: 1 dependencies of derivation '/nix/store/g1hl3ahkm8jyjmc4wl78n7b799k3a6qw-perl5.34.0-Test-File-aarch64-unknown-linux-gnu-1.443.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d7f4knn08r6vsds9x5fpxnl94p7bzcd1-perl5.34.0-Data-OptList-aarch64-unknown-linux-gnu-0.110.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r4zqy5zi46348z9q7sdnjcl56z8dm06f-perl5.34.0-Sub-Exporter-aarch64-unknown-linux-gnu-0.987.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p5djazyplwj7fdkjy0dhprgqv1pbdky3-perl5.34.0-Cwd-Guard-aarch64-unknown-linux-gnu-0.05.drv' failed to build
error: builder for '/nix/store/4vgcqw6r7379rj8v63fwvjigw3jwcam0-perl5.34.0-Devel-GlobalDestruction-aarch64-unknown-linux-gnu-0.14.drv' failed with exit code 255;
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
       For full logs, run 'nix log /nix/store/4vgcqw6r7379rj8v63fwvjigw3jwcam0-perl5.34.0-Devel-GlobalDestruction-aarch64-unknown-linux-gnu-0.14.drv'.
error: builder for '/nix/store/zkdn7s6sd3bcpp8gdl0wwh014kjag7gj-perl5.34.0-File-ShareDir-aarch64-unknown-linux-gnu-1.118.drv' failed with exit code 255;
       last 10 log lines:
       > BEGIN failed--compilation aborted at /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Handle.pm line 268.
       > Compilation failed in require at /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Seekable.pm line 100.
       > BEGIN failed--compilation aborted at /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Seekable.pm line 100.
       > Compilation failed in require at /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/File.pm line 132.
       > BEGIN failed--compilation aborted at /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/File.pm line 132.
       > Compilation failed in require at inc/latest/private.pm line 10.
       > BEGIN failed--compilation aborted at inc/latest/private.pm line 10.
       > Compilation failed in require at inc/latest.pm line 5.
       > Compilation failed in require at Makefile.PL line 18.
       > BEGIN failed--compilation aborted at Makefile.PL line 18.
       For full logs, run 'nix log /nix/store/zkdn7s6sd3bcpp8gdl0wwh014kjag7gj-perl5.34.0-File-ShareDir-aarch64-unknown-linux-gnu-1.118.drv'.
error: 2 dependencies of derivation '/nix/store/hpjlcjgrlbc1xmk4bqjvddbag107lllk-perl5.34.0-Module-Build-Tiny-aarch64-unknown-linux-gnu-0.039.drv' failed to build
error: 2 dependencies of derivation '/nix/store/39vnmf185q3gm38kz9kng7zfvwxc2qds-perl5.34.0-Devel-CheckCompiler-aarch64-unknown-linux-gnu-0.07.drv' failed to build
error: 2 dependencies of derivation '/nix/store/9iwiv298ndnxnw2g9gd26hglw5hjskdq-perl5.34.0-Readonly-aarch64-unknown-linux-gnu-2.05.drv' failed to build
error: 2 dependencies of derivation '/nix/store/s153nckq4yph06xwgf89jgang8s1zd76-perl5.34.0-IPC-Run-aarch64-unknown-linux-gnu-20200505.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5w0iyzr45a6jd2fmiixbsxr86b1mgllr-perl5.34.0-B-C-aarch64-unknown-linux-gnu-1.57.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rxh81rpjrv90srfr6yfn9gib8yb2rm1l-perl5.34.0-Sub-Name-aarch64-unknown-linux-gnu-0.26.drv' failed to build
error: 3 dependencies of derivation '/nix/store/l9z6rx5icnz9lx2c83girp4pifqzxd36-perl5.34.0-Module-Build-XSUtil-aarch64-unknown-linux-gnu-0.19.drv' failed to build
error: builder for '/nix/store/8p84jmhvivzjpg1zc3hqvp62rw3pniyh-perl5.34.0-XML-SAX-aarch64-unknown-linux-gnu-1.02.drv' failed with exit code 2;
       last 10 log lines:
       > Installing /nix/store/dqshr1fifjhsk5fk801560rm7r549nxg-perl5.34.0-XML-SAX-aarch64-unknown-linux-gnu-1.02/share/man/man3/XML::SAX.3
       > Installing /nix/store/dqshr1fifjhsk5fk801560rm7r549nxg-perl5.34.0-XML-SAX-aarch64-unknown-linux-gnu-1.02/share/man/man3/XML::SAX::ParserFactory.3
       > Installing /nix/store/dqshr1fifjhsk5fk801560rm7r549nxg-perl5.34.0-XML-SAX-aarch64-unknown-linux-gnu-1.02/share/man/man3/XML::SAX::PurePerl.3
       > Installing /nix/store/dqshr1fifjhsk5fk801560rm7r549nxg-perl5.34.0-XML-SAX-aarch64-unknown-linux-gnu-1.02/share/man/man3/XML::SAX::Intro.3
       > Installing /nix/store/dqshr1fifjhsk5fk801560rm7r549nxg-perl5.34.0-XML-SAX-aarch64-unknown-linux-gnu-1.02/share/man/man3/XML::SAX::PurePerl::Reader.3
       > Installing /nix/store/dqshr1fifjhsk5fk801560rm7r549nxg-perl5.34.0-XML-SAX-aarch64-unknown-linux-gnu-1.02/share/man/man3/XML::SAX::DocumentLocator.3
       > Appending installation info to /nix/store/dqshr1fifjhsk5fk801560rm7r549nxg-perl5.34.0-XML-SAX-aarch64-unknown-linux-gnu-1.02/lib/perl5/5.34.0/aarch64-linux/perllocal.pod
       > Can't locate XML/SAX.pm in @INC (you may need to install the XML::SAX module) (@INC contains: /nix/store/2yv52007mlql4rgqhb8c0qfx8ks7jj5q-perl-5.34.0-aarch64-unknown-linux-gnu-mini/lib/perl5/cross_perl/5.
34.0 /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0 /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-li
nux /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.34.0 /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/site_per
l/5.34.0/aarch64-linux /nix/store/597mk14ahj87v7asnsczfagi062g404c-perl5.34.0-XML-NamespaceSupport-aarch64-unknown-linux-gnu-1.12/lib/perl5/site_perl/5.34.0 /nix/store/597mk14ahj87v7asnsczfagi062g404c-perl5.34.0-X
ML-NamespaceSupport-aarch64-unknown-linux-gnu-1.12/lib/perl5/site_perl/5.34.0/aarch64-linux /nix/store/65ddn7172p62cs24s3yzzya7ldaix5hl-perl5.34.0-XML-SAX-Base-aarch64-unknown-linux-gnu-1.09/lib/perl5/site_perl/5.
34.0 /nix/store/65ddn7172p62cs24s3yzzya7ldaix5hl-perl5.34.0-XML-SAX-Base-aarch64-unknown-linux-gnu-1.09/lib/perl5/site_perl/5.34.0/aarch64-linux /nix/store/dqshr1fifjhsk5fk801560rm7r549nxg-perl5.34.0-XML-SAX-aarch
64-unknown-linux-gnu-1.02/lib/perl5/site_perl .).
       > BEGIN failed--compilation aborted.
       > make: *** [Makefile:742: install_sax_pureperl] Error 2
       For full logs, run 'nix log /nix/store/8p84jmhvivzjpg1zc3hqvp62rw3pniyh-perl5.34.0-XML-SAX-aarch64-unknown-linux-gnu-1.02.drv'.
error: 1 dependencies of derivation '/nix/store/4p6z2qnp5n3x1k9pzcsrwynjx031697h-perl5.34.0-Dist-CheckConflicts-aarch64-unknown-linux-gnu-0.11.drv' failed to build
error: 1 dependencies of derivation '/nix/store/spyr9r0vdz217kxabvfa1lj6dvfhk1z0-perl5.34.0-File-Copy-Recursive-aarch64-unknown-linux-gnu-0.45.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ahbn18byb3gxsmyv3mr66wpmpyzzxa2c-perl5.34.0-Module-Implementation-aarch64-unknown-linux-gnu-0.09.drv' failed to build
error: 3 dependencies of derivation '/nix/store/scy3bffsnjbn3xznliiv900sx374y9h9-perl5.34.0-Mouse-aarch64-unknown-linux-gnu-2.5.10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gf4g4yn6xl12jrd80rjmdncswsi3iksa-perl5.34.0-B-Hooks-EndOfScope-aarch64-unknown-linux-gnu-0.24.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dhan9nza7ccddlq8mbd3ajlf8387f3gr-perl5.34.0-Module-Runtime-Conflicts-aarch64-unknown-linux-gnu-0.003.drv' failed to build
error: 2 dependencies of derivation '/nix/store/4pp7721rgr7gi88r1123vfc12lr9qjpg-perl5.34.0-Package-Stash-aarch64-unknown-linux-gnu-0.39.drv' failed to build
error: 2 dependencies of derivation '/nix/store/46nhqq09jfvw3ncz3rqq58706la6bb5r-perl5.34.0-Class-Load-aarch64-unknown-linux-gnu-0.25.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z4xgrs9mmskrdafprixz5makd2zd3h5h-perl5.34.0-Devel-OverloadInfo-aarch64-unknown-linux-gnu-0.005.drv' failed to build
error: 3 dependencies of derivation '/nix/store/ccv3n5gm9pdrvdy12chnvnpaz0gay26d-perl5.34.0-Package-DeprecationManager-aarch64-unknown-linux-gnu-0.17.drv' failed to build
error: 2 dependencies of derivation '/nix/store/mi675qr3wr228w0pxfi20mi8lnwz4142-perl5.34.0-namespace-clean-aarch64-unknown-linux-gnu-0.27.drv' failed to build
error: 1 dependencies of derivation '/nix/store/73hn4lq6ba4ljj5nnimc4k3q4pniqqp0-perl5.34.0-Class-Load-XS-aarch64-unknown-linux-gnu-0.10.drv' failed to build
error: builder for '/nix/store/75ynmb7wpqs2lnch145c7kc5sxlzg1lb-perl5.34.0-XS-Object-Magic-aarch64-unknown-linux-gnu-0.05.drv' failed with exit code 255;
       last 10 log lines:
       > Compilation failed in require at /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Handle.pm line 268.
       > BEGIN failed--compilation aborted at /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Handle.pm line 268.
       > Compilation failed in require at /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Seekable.pm line 100.
       > BEGIN failed--compilation aborted at /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/Seekable.pm line 100.
       > Compilation failed in require at /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/File.pm line 132.
       > BEGIN failed--compilation aborted at /nix/store/5s32a4wfrrywx7g4kfcff5i2lcwp52nk-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/IO/File.pm line 132.
       > Compilation failed in require at /nix/store/w99552yncm3kqzm8q0x3s31qzjmkpfqq-perl5.34.0-ExtUtils-Depends-aarch64-unknown-linux-gnu-0.8000/lib/perl5/site_perl/5.34.0/ExtUtils/Depends.pm line 114.
       > BEGIN failed--compilation aborted at /nix/store/w99552yncm3kqzm8q0x3s31qzjmkpfqq-perl5.34.0-ExtUtils-Depends-aarch64-unknown-linux-gnu-0.8000/lib/perl5/site_perl/5.34.0/ExtUtils/Depends.pm line 114.
       > Compilation failed in require at Makefile.PL line 11.
       > BEGIN failed--compilation aborted at Makefile.PL line 11.
       For full logs, run 'nix log /nix/store/75ynmb7wpqs2lnch145c7kc5sxlzg1lb-perl5.34.0-XS-Object-Magic-aarch64-unknown-linux-gnu-0.05.drv'.
error: 1 dependencies of derivation '/nix/store/kq3hjqr8g47xrma8i2aj1myr3fgpdnff-perl5.34.0-Moo-aarch64-unknown-linux-gnu-2.004004.drv' failed to build
error: 5 dependencies of derivation '/nix/store/gwkr7r4xq8x46q69y14lkh3sgj3b4g7q-perl5.34.0-Test-CleanNamespaces-aarch64-unknown-linux-gnu-0.24.drv' failed to build
error: builder for '/nix/store/z17r8411aaz3s099dpsdij7zsqm5kss6-perl5.34.0-AnyEvent-I3-aarch64-unknown-linux-gnu-0.17.drv' failed with exit code 255;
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
       For full logs, run 'nix log /nix/store/z17r8411aaz3s099dpsdij7zsqm5kss6-perl5.34.0-AnyEvent-I3-aarch64-unknown-linux-gnu-0.17.drv'.
error: 7 dependencies of derivation '/nix/store/bi81j3bxh47yc65xp6rcw8f2gjijryrh-perl5.34.0-Moose-aarch64-unknown-linux-gnu-2.2013.drv' failed to build
error: 2 dependencies of derivation '/nix/store/clc45l53jhgq06c1c8b3l2kh224x4fbb-perl5.34.0-Any-Moose-aarch64-unknown-linux-gnu-0.27.drv' failed to build
error: 2 dependencies of derivation '/nix/store/j8rz4xx1xyfjsc4jrz689kvgvwin6i3z-perl5.34.0-MouseX-NativeTraits-aarch64-unknown-linux-gnu-1.09.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wpnx905rd1k34i9cfqm61vkrv66ymsy7-perl5.34.0-Pegex-aarch64-unknown-linux-gnu-0.75.drv' failed to build
error: 3 dependencies of derivation '/nix/store/lmxpssqy23nzp9vjxf1c2hq963zgb6yk-perl5.34.0-Inline-C-aarch64-unknown-linux-gnu-0.81.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9sgmrbq9nsd8rv49ah50ilrhsbc4kdwd-perl5.34.0-XML-SAX-Expat-aarch64-unknown-linux-gnu-0.51.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jcp7bbzp4bchp4fs0z2x5499sfjc0kzp-perl5.34.0-XML-Simple-aarch64-unknown-linux-gnu-2.25.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z66n0bwjqkd1x3g0c3x2ljcq7m1gb802-perl5.34.0-XML-Descent-aarch64-unknown-linux-gnu-1.04.drv' failed to build
error: 5 dependencies of derivation '/nix/store/3abn76ppdw6hdxm0ygn7wn85cabpjc0r-perl5.34.0-X11-XCB-aarch64-unknown-linux-gnu-0.18.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2n9w8v4ilmhxg4gm15s4r5ki92w2595n-mesa-aarch64-unknown-linux-gnu-21.2.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v96yll84cj1pv29xj5jzhw9lwdavw3yy-egl-wayland-aarch64-unknown-linux-gnu-1.1.7.drv' failed to build
error: 2 dependencies of derivation '/nix/store/1bpmkd4lasy42vl3y7kq7h2plch3gl1c-xwayland-aarch64-unknown-linux-gnu-21.1.2.drv' failed to build
error: builder for '/nix/store/87sqvkkj3iz4a0x2wd7qh3hxvfnci4b2-opensp-aarch64-unknown-linux-gnu-1.5.2.drv' failed with exit code 1;
       last 10 log lines:
       > checking for setlocale... (cached) yes
       > checking for Windows and DOS and OS/2 style pathnames... no
       > checking whether to include support for http... no
       > checking for default catalog... none
       > checking for default search path... none
       > checking whether to include support for XML Formatted Messages... no
       > checking whether to include DTDDECL support... yes
       > checking whether to build docs (man and html)... yes
       > checking for xmlto... no
       > configure: error: could not find xmlto; set XMLTO or consider --disable-doc-build
       For full logs, run 'nix log /nix/store/87sqvkkj3iz4a0x2wd7qh3hxvfnci4b2-opensp-aarch64-unknown-linux-gnu-1.5.2.drv'.
error: 1 dependencies of derivation '/nix/store/hy7vshh1z0y2aq6932026lhpbfg017n4-xorg-server-aarch64-unknown-linux-gnu-1.20.13.drv' failed to build
error: builder for '/nix/store/8lngkfpdg14wkygp2x3k4dls0xy8ikma-ghostscript-aarch64-unknown-linux-gnu-9.53.3.drv' failed with exit code 1;
       last 10 log lines:
       > checking for x86_64-unknown-linux-gnu-cc... no
       > checking for cc... no
       > checking for x86_64-unknown-linux-gnu-cl.exe... no
       > checking for cl.exe... no
       > checking for x86_64-unknown-linux-gnu-clang... no
       > checking for clang... no
       > configure: error: in `/build/ghostscript-9.53.3/auxtmp2849630813':
       > configure: error: no acceptable C compiler found in $PATH
       > See `config.log' for more details
       > configure: error: Recursive call to configure script failed
       For full logs, run 'nix log /nix/store/8lngkfpdg14wkygp2x3k4dls0xy8ikma-ghostscript-aarch64-unknown-linux-gnu-9.53.3.drv'.
error: 1 dependencies of derivation '/nix/store/if29dzlqbpphr1nh437lf2li9yz9qq3d-fonts.conf.drv' failed to build
error: 2 dependencies of derivation '/nix/store/3h06nb6bkp9arndmyhp3p5n1xwqxjfyp-xvfb-run-aarch64-unknown-linux-gnu.drv' failed to build
error: 2 dependencies of derivation '/nix/store/kg9kvcpxgmyzn51lr0ksari8g3wg8f7w-wlroots-aarch64-unknown-linux-gnu-0.14.1.drv' failed to build
error: builder for '/nix/store/bdgs8v8kf4amlr3y53kn0jyafz4s822b-librsvg-aarch64-unknown-linux-gnu-2.52.3.drv' failed with exit code 2;
       last 10 log lines:
       > error: linker `cc` not found
       >   |
       >   = note: No such file or directory (os error 2)
       >
       > error: could not compile `librsvg` due to previous error
       > make[2]: *** [Makefile:1572: /build/librsvg-2.52.3/target/aarch64-unknown-linux-gnu/release/rsvg-convert] Error 101
       > make[2]: Leaving directory '/build/librsvg-2.52.3'
       > make[1]: *** [Makefile:1077: all-recursive] Error 1
       > make[1]: Leaving directory '/build/librsvg-2.52.3'
       > make: *** [Makefile:710: all] Error 2
       For full logs, run 'nix log /nix/store/bdgs8v8kf4amlr3y53kn0jyafz4s822b-librsvg-aarch64-unknown-linux-gnu-2.52.3.drv'.
error: 2 dependencies of derivation '/nix/store/apk19969mjx747md35g5a783lhr550l6-sway-unwrapped-aarch64-unknown-linux-gnu-1.6.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jq5kx0ybr4gk4x0m0gf7b8k79cvr61ga-sway.drv' failed to build
[1/219/221 built (21 failed), 0.0 MiB DL] building guile-aarch64-unknown-linux-gnu-2.2.7 (buildPhase): ;;;       newer than compiled /nix/store/gm7i1xmp5b4n4p70625lh9fkbmvqm6ib-guile-2.2.7/lib/guile/2.2/ccache/sys
[1/219/221 built (21 failed), 0.0 MiB DL] building guile-aarch64-unknown-linux-gnu-2.2.7 (buildPhase): ;;;       newer than
error: builder for '/nix/store/jrdqld3blvbkk3hvvfhv56db53vg86xn-gi-docgen-2021.8-aarch64-unknown-linux-gnu.drv' failed with exit code 2;
       last 10 log lines:
       >     p, out, err = mesonlib.Popen_safe(
       >   File "/nix/store/wsq5laql00qyp8njmcjrrp5m2mn4j2qy-meson-0.57.1/lib/python3.9/site-packages/mesonbuild/mesonlib/universal.py", line 1320, in Popen_safe
       >     p = subprocess.Popen(args, universal_newlines=True, close_fds=False,
       >   File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/subprocess.py", line 951, in __init__
       >     self._execute_child(args, executable, preexec_fn, close_fds,
       >   File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/subprocess.py", line 1709, in _execute_child
       >     self._posix_spawn(args, executable, env, restore_signals,
       >   File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/subprocess.py", line 1654, in _posix_spawn
       >     self.pid = os.posix_spawn(executable, args, env, **kwargs)
       > OSError: [Errno 8] Exec format error: '/nix/store/m0pv44jvpmmnfi952wwnhfh8l6yadqdl-python3-aarch64-unknown-linux-gnu-3.9.6/bin/python3'
       For full logs, run 'nix log /nix/store/jrdqld3blvbkk3hvvfhv56db53vg86xn-gi-docgen-2021.8-aarch64-unknown-linux-gnu.drv'.
error: builder for '/nix/store/wgklacn0fjrrwj2mig93q462y379irc4-graphviz-aarch64-unknown-linux-gnu-2.49.3.drv' failed with exit code 2;
       last 10 log lines:
       > graph.c: In function 'agopen':
       > graph.c:41:11: note: parameter passing for argument of type 'Agdesc_t' {aka 'struct Agdesc_s'} changed in GCC 9.1
       >    41 | Agraph_t *agopen(char *name, Agdesc_t desc, Agdisc_t * arg_disc)
       >       |           ^~~~~~
       > make[3]: Leaving directory '/build/source/lib/cgraph'
       > make[2]: *** [Makefile:589: all-recursive] Error 1
       > make[2]: Leaving directory '/build/source/lib'
       > make[1]: *** [Makefile:831: all-recursive] Error 1
       > make[1]: Leaving directory '/build/source'
       > make: *** [Makefile:639: all] Error 2
       For full logs, run 'nix log /nix/store/wgklacn0fjrrwj2mig93q462y379irc4-graphviz-aarch64-unknown-linux-gnu-2.49.3.drv'.
error: builder for '/nix/store/5aj1vlamz4xkxaj0sdbypzp5pvd64zkw-help2man-aarch64-unknown-linux-gnu-1.48.5.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/h9381xijifgizsqi9s8lf27517mywaw9-help2man-1.48.5.tar.xz
       > source root is help2man-1.48.5
       > setting SOURCE_DATE_EPOCH to timestamp 1629635587 of file help2man-1.48.5/po/zh_CN.gmo
       > patching sources
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > configure flags: --prefix=/nix/store/wl914bvcanmvw0crfahn1xqfjqsf7j10-help2man-aarch64-unknown-linux-gnu-1.48.5 --build=x86_64-unknown-linux-gnu --host=aarch64-unknown-linux-gnu
       > checking for perl... no
       > configure: error: perl 5.8 required
       For full logs, run 'nix log /nix/store/5aj1vlamz4xkxaj0sdbypzp5pvd64zkw-help2man-aarch64-unknown-linux-gnu-1.48.5.drv'.
error: 8 dependencies of derivation '/nix/store/3k27bnrs8fj0kmyjqjxy5s5yww6nhpz1-i3-aarch64-unknown-linux-gnu-4.20.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b26r1mf5dnlydwz5mksfxp9lsd1x7xxh-itstool-aarch64-unknown-linux-gnu-2.0.6.drv' failed to build
error: builder for '/nix/store/cg63qiag3p3ylg18k0gvv31hm1fzmisp-libnotify-aarch64-unknown-linux-gnu-0.7.9.drv' failed with exit code 1;
       last 10 log lines:
       > Program glib-genmarshal found: YES (/nix/store/wvnnkil0zb1xnn8xdfngxiaqahja77r2-glib-2.70.1-dev/bin/glib-genmarshal)
       > Compiler for C supports link arguments -Wl,--version-script,/build/libnotify-0.7.9/libnotify/libnotify.map: YES
       > Program g-ir-scanner found: YES (/nix/store/gj0ihmdhgs3kj4ax8r61zwanqvdimj2j-gobject-introspection-1.70.0-dev/bin/g-ir-scanner)
       > Did not find CMake 'cmake'
       > Found CMake: NO
       > Build-time dependency gobject-introspection-1.0 found: NO
       >
       > libnotify/meson.build:74:8: ERROR: Pkg-config binary for machine MachineChoice.BUILD not found. Giving up.
       >
       > A full log can be found at /build/libnotify-0.7.9/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/cg63qiag3p3ylg18k0gvv31hm1fzmisp-libnotify-aarch64-unknown-linux-gnu-0.7.9.drv'.
error: 2 dependencies of derivation '/nix/store/9rfcqwq230pla3rggqkp0rss4rcjrm6i-sway-1.6.1.drv' failed to build
error: 2 dependencies of derivation '/nix/store/6l8g8pynnxppgqalj6s4h7vr3g69k4ad-docbook2X-aarch64-unknown-linux-gnu-0.8.8.drv' failed to build
error: build of '/nix/store/3abn76ppdw6hdxm0ygn7wn85cabpjc0r-perl5.34.0-X11-XCB-aarch64-unknown-linux-gnu-0.18.drv', '/nix/store/3k27bnrs8fj0kmyjqjxy5s5yww6nhpz1-i3-aarch64-unknown-linux-gnu-4.20.drv', '/nix/store
/5aj1vlamz4xkxaj0sdbypzp5pvd64zkw-help2man-aarch64-unknown-linux-gnu-1.48.5.drv', '/nix/store/6l8g8pynnxppgqalj6s4h7vr3g69k4ad-docbook2X-aarch64-unknown-linux-gnu-0.8.8.drv', '/nix/store/87sqvkkj3iz4a0x2wd7qh3hxvf
nci4b2-opensp-aarch64-unknown-linux-gnu-1.5.2.drv', '/nix/store/8lngkfpdg14wkygp2x3k4dls0xy8ikma-ghostscript-aarch64-unknown-linux-gnu-9.53.3.drv', '/nix/store/9rfcqwq230pla3rggqkp0rss4rcjrm6i-sway-1.6.1.drv', '/n
ix/store/b26r1mf5dnlydwz5mksfxp9lsd1x7xxh-itstool-aarch64-unknown-linux-gnu-2.0.6.drv', '/nix/store/bdgs8v8kf4amlr3y53kn0jyafz4s822b-librsvg-aarch64-unknown-linux-gnu-2.52.3.drv', '/nix/store/cg63qiag3p3ylg18k0gvv
31hm1fzmisp-libnotify-aarch64-unknown-linux-gnu-0.7.9.drv', '/nix/store/i0r55bcgjixzwnk50qyl9cp37krngcf0-xcb-util-xrm-aarch64-unknown-linux-gnu-1.3.drv', '/nix/store/jrdqld3blvbkk3hvvfhv56db53vg86xn-gi-docgen-2021
.8-aarch64-unknown-linux-gnu.drv', '/nix/store/wgklacn0fjrrwj2mig93q462y379irc4-graphviz-aarch64-unknown-linux-gnu-2.49.3.drv' failed
```
