From: "tianyaochou" <tianyaochou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: clisp on x86_64-darwin in preConfigure
Date: Fri, 29 Sep 2023 15:17:14 +0000
Message-ID: <258050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258050
X-GitHub-Login: tianyaochou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *clisp*

### Build log

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/b3s7xxpgwwwxcfdnyrnir3v75fagz6sp-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/1hh91wzm5hy44fmv6faypf810jhdgzy1-gnulib_aarch64.patch
patching file src/gllib/vma-iter.c
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
aclocal: warning: autoconf input should be named 'configure.ac', not 'configure.in'
autoreconf: configure.in: AM_GNU_GETTEXT is used, but not AM_GNU_GETTEXT_VERSION
libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'build-aux'.
libtoolize: copying file 'build-aux/ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libtoolize: copying file 'm4/libtool.m4'
libtoolize: copying file 'm4/ltoptions.m4'
libtoolize: copying file 'm4/ltsugar.m4'
libtoolize: copying file 'm4/ltversion.m4'
libtoolize: copying file 'm4/lt~obsolete.m4'
libtoolize: Consider adding '-I m4' to ACLOCAL_AMFLAGS in Makefile.am.
aclocal: warning: autoconf input should be named 'configure.ac', not 'configure.in'
automake: warning: autoconf input should be named 'configure.ac', not 'configure.in'
configure.in:34: installing 'build-aux/compile'
configure.in:23: installing 'build-aux/missing'
automake: warning: autoconf input should be named 'configure.ac', not 'configure.in'
gllib/Makefile.am: installing 'build-aux/depcomp'
/private/tmp/nix-build-clisp-2.50pre20230112.drv-0/source
aclocal: warning: autoconf input should be named 'configure.ac', not 'configure.in'
autoreconf: cannot create $cl_cv_clisp_libdir/build-aux: No such file or directory
/private/tmp/nix-build-clisp-2.50pre20230112.drv-0/source
aclocal: warning: autoconf input should be named 'configure.ac', not 'configure.in'
autoreconf: cannot create $cl_cv_clisp_libdir/build-aux: No such file or directory
/private/tmp/nix-build-clisp-2.50pre20230112.drv-0/source
aclocal: warning: autoconf input should be named 'configure.ac', not 'configure.in'
aclocal: warning: couldn't open directory '../../src': No such file or directory
aclocal: error: couldn't open directory '../../src/m4': No such file or directory
autoreconf: aclocal failed with exit status: 1
/nix/store/rz54rq2civz8a7hlqgw30japnycv4d0q-stdenv-darwin/setup: line 153: pop_var_context: head of shell_variables not a function context
```

### Additional context

Fail to build clisp on x86_64-darwin

### Notify maintainers

@raskin, @tobim, @lukego, @nagy, @uthar, @hraban

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-darwin"`
 - host os: `Darwin 23.0.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(tianyaochou): `""`
 - channels(root): `"nixpkgs-22.05-darwin-22.05-darwin"`
 - nixpkgs: `not found`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258050
