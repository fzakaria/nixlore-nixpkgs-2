From: "lurch" <lurch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openocd-rp2040: init at version 0.12.0
Date: Mon, 07 Aug 2023 18:50:00 +0000
Message-ID: <179713.c1668414387@nixpkgs.nixlore.dev>
In-Reply-To: <179713@nixpkgs.nixlore.dev>
References: <179713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179713#issuecomment-1668414387
X-GitHub-Login: lurch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how NixOS works, but if I do this I can get it to build whilst avoiding your `fatal: not a git repository` error:
```bash
$ cd $(mktemp -d)
$ git clone https://github.com/raspberrypi/openocd
Cloning into 'openocd'...
remote: Enumerating objects: 77844, done.
remote: Counting objects: 100% (18923/18923), done.
remote: Compressing objects: 100% (3172/3172), done.
remote: Total 77844 (delta 15836), reused 18651 (delta 15697), pack-reused 58921
Receiving objects: 100% (77844/77844), 22.09 MiB | 16.41 MiB/s, done.
Resolving deltas: 100% (63734/63734), done.
$ cd openocd
$ git submodule update --init
Submodule 'jimtcl' (https://github.com/msteveb/jimtcl.git) registered for path 'jimtcl'
Submodule 'src/jtag/drivers/libjaylink' (https://gitlab.zapb.de/libjaylink/libjaylink.git) registered for path 'src/jtag/drivers/libjaylink'
Submodule 'tools/git2cl' (https://git.savannah.nongnu.org/git/git2cl.git) registered for path 'tools/git2cl'
Cloning into '/tmp/tmp.1i4cwB4bA2/openocd/jimtcl'...
Cloning into '/tmp/tmp.1i4cwB4bA2/openocd/src/jtag/drivers/libjaylink'...
Cloning into '/tmp/tmp.1i4cwB4bA2/openocd/tools/git2cl'...
Submodule path 'jimtcl': checked out 'a77ef1a6218fad4c928ddbdc03c1aedc41007e70'
Submodule path 'src/jtag/drivers/libjaylink': checked out '0d23921a05d5d427332a142d154c213d0c306eb1'
Submodule path 'tools/git2cl': checked out '8373c9f74993e218a08819cbcdbab3f3564bbeba'
$ rm -rf .git
$ SKIP_SUBMODULE=1 ./bootstrap 
+ aclocal --warnings=all
+ libtoolize --automake --copy
+ autoconf --warnings=all
+ autoheader --warnings=all
+ automake --warnings=all --gnu --add-missing --copy
configure.ac:24: installing 'build-aux/compile'
configure.ac:42: installing 'build-aux/config.guess'
configure.ac:42: installing 'build-aux/config.sub'
configure.ac:19: installing 'build-aux/install-sh'
configure.ac:19: installing 'build-aux/missing'
Makefile.am: installing './INSTALL'
Makefile.am: installing 'build-aux/depcomp'
Makefile.am:26: installing 'build-aux/mdate-sh'
Makefile.am:26: installing 'build-aux/texinfo.tex'
Skipping submodule setup
Generating build system...
libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'build-aux'.
libtoolize: copying file 'build-aux/config.guess'
libtoolize: copying file 'build-aux/config.sub'
libtoolize: copying file 'build-aux/install-sh'
libtoolize: copying file 'build-aux/ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libtoolize: copying file 'm4/libtool.m4'
libtoolize: copying file 'm4/ltoptions.m4'
libtoolize: copying file 'm4/ltsugar.m4'
libtoolize: copying file 'm4/ltversion.m4'
libtoolize: copying file 'm4/lt~obsolete.m4'
configure.ac:44: installing 'build-aux/ar-lib'
configure.ac:37: installing 'build-aux/compile'
configure.ac:30: installing 'build-aux/missing'
libjaylink/Makefile.am: installing 'build-aux/depcomp'
Bootstrap complete. Quick build instructions:
./configure ....
```

Alternatively, you can do:
```bash
$ cd $(mktemp -d)
$ git clone --recursive https://github.com/raspberrypi/openocd
Cloning into 'openocd'...
remote: Enumerating objects: 77844, done.
remote: Counting objects: 100% (18923/18923), done.
remote: Compressing objects: 100% (3172/3172), done.
remote: Total 77844 (delta 15836), reused 18651 (delta 15697), pack-reused 58921
Receiving objects: 100% (77844/77844), 22.09 MiB | 14.83 MiB/s, done.
Resolving deltas: 100% (63734/63734), done.
Submodule 'jimtcl' (https://github.com/msteveb/jimtcl.git) registered for path 'jimtcl'
Submodule 'src/jtag/drivers/libjaylink' (https://gitlab.zapb.de/libjaylink/libjaylink.git) registered for path 'src/jtag/drivers/libjaylink'
Submodule 'tools/git2cl' (https://git.savannah.nongnu.org/git/git2cl.git) registered for path 'tools/git2cl'
Cloning into '/tmp/tmp.BgtaU6yc6t/openocd/jimtcl'...
remote: Enumerating objects: 9372, done.        
remote: Counting objects: 100% (1157/1157), done.        
remote: Compressing objects: 100% (500/500), done.        
remote: Total 9372 (delta 740), reused 1029 (delta 652), pack-reused 8215        
Receiving objects: 100% (9372/9372), 15.65 MiB | 13.92 MiB/s, done.
Resolving deltas: 100% (6063/6063), done.
Cloning into '/tmp/tmp.BgtaU6yc6t/openocd/src/jtag/drivers/libjaylink'...
remote: Enumerating objects: 1199, done.        
remote: Total 1199 (delta 0), reused 0 (delta 0), pack-reused 1199        
Receiving objects: 100% (1199/1199), 272.88 KiB | 2.84 MiB/s, done.
Resolving deltas: 100% (912/912), done.
Cloning into '/tmp/tmp.BgtaU6yc6t/openocd/tools/git2cl'...
remote: Counting objects: 66, done.        
remote: Compressing objects: 100% (32/32), done.        
remote: Total 66 (delta 34), reused 66 (delta 34)        
Submodule path 'jimtcl': checked out 'a77ef1a6218fad4c928ddbdc03c1aedc41007e70'
Submodule path 'src/jtag/drivers/libjaylink': checked out '0d23921a05d5d427332a142d154c213d0c306eb1'
Submodule path 'tools/git2cl': checked out '8373c9f74993e218a08819cbcdbab3f3564bbeba'
$ cd openocd
$ rm -rf .git
$ SKIP_SUBMODULE=1 ./bootstrap 
+ aclocal --warnings=all
+ libtoolize --automake --copy
+ autoconf --warnings=all
+ autoheader --warnings=all
+ automake --warnings=all --gnu --add-missing --copy
configure.ac:24: installing 'build-aux/compile'
configure.ac:42: installing 'build-aux/config.guess'
configure.ac:42: installing 'build-aux/config.sub'
configure.ac:19: installing 'build-aux/install-sh'
configure.ac:19: installing 'build-aux/missing'
Makefile.am: installing './INSTALL'
Makefile.am: installing 'build-aux/depcomp'
Makefile.am:26: installing 'build-aux/mdate-sh'
Makefile.am:26: installing 'build-aux/texinfo.tex'
Skipping submodule setup
Generating build system...
libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'build-aux'.
libtoolize: copying file 'build-aux/config.guess'
libtoolize: copying file 'build-aux/config.sub'
libtoolize: copying file 'build-aux/install-sh'
libtoolize: copying file 'build-aux/ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libtoolize: copying file 'm4/libtool.m4'
libtoolize: copying file 'm4/ltoptions.m4'
libtoolize: copying file 'm4/ltsugar.m4'
libtoolize: copying file 'm4/ltversion.m4'
libtoolize: copying file 'm4/lt~obsolete.m4'
configure.ac:44: installing 'build-aux/ar-lib'
configure.ac:37: installing 'build-aux/compile'
configure.ac:30: installing 'build-aux/missing'
libjaylink/Makefile.am: installing 'build-aux/depcomp'
Bootstrap complete. Quick build instructions:
./configure ....
```
