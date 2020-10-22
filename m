From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perldevel: 5.33.2 -> 5.33.3, perl-cross: f59d2b6 -> 65e06e2
Date: Thu, 22 Oct 2020 18:55:05 +0000
Message-ID: <101336.c714694068@nixpkgs.nixlore.dev>
In-Reply-To: <101336@nixpkgs.nixlore.dev>
References: <101336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101336#issuecomment-714694068
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine on my Slackware/Nix:
```
[nix-shell:~/.cache/nixpkgs-review/pr-101336]$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.240, Slackware, 14.2`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(zakame): `"nixpkgs-21.03pre246624.cfed29bfcb2"`
 - nixpkgs: `/home/zakame/.cache/nixpkgs-review/pr-101336/nixpkgs`

[nix-shell:~/.cache/nixpkgs-review/pr-101336]$ results/perldevel/bin/perl -V
Summary of my perl5 (revision 5 version 33 subversion 3) configuration:
   
  Platform:
    osname=linux
    osvers=gnulinux
    archname=x86_64-linux-thread-multi
    uname='linux x86_64 gnulinux '
    config_args='-de -Dcc=cc -Uinstallusrbinperl -Dinstallstyle=lib/perl5 -Duseshrplib -Dlocincpth=/no-such-path/include -Dloclibpth=/nix/store/bdf8iipzya03h2amgfncqpclf6bmy3a1-glibc-2.32/lib -Dusedevel -Uversiononly -Dusethreads -Dprefix=/nix/store/hicwxzmr2g0n4vbsrknv8hgmyhb5i8bs-perl-5.33.3 -Dman1dir=/nix/store/hicwxzmr2g0n4vbsrknv8hgmyhb5i8bs-perl-5.33.3/share/man/man1 -Dman3dir=/nix/store/hicwxzmr2g0n4vbsrknv8hgmyhb5i8bs-perl-5.33.3/share/man/man3'
    hint=recommended
    useposix=true
    d_sigaction=define
    useithreads=define
    usemultiplicity=define
    use64bitint=define
    use64bitall=define
    uselongdouble=undef
    usemymalloc=n
    default_inc_excludes_dot=define
  Compiler:
    cc='cc'
    ccflags ='-D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64'
    optimize='-O2'
    cppflags='-D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include'
    ccversion=''
    gccversion='9.3.0'
    gccosandvers=''
    intsize=4
    longsize=8
    ptrsize=8
    doublesize=8
    byteorder=12345678
    doublekind=3
    d_longlong=define
    longlongsize=8
    d_longdbl=define
    longdblsize=16
    longdblkind=3
    ivtype='long'
    ivsize=8
    nvtype='double'
    nvsize=8
    Off_t='off_t'
    lseeksize=8
    alignbytes=8
    prototype=define
  Linker and Libraries:
    ld='cc'
    ldflags =' -fstack-protector-strong -L/nix/store/bdf8iipzya03h2amgfncqpclf6bmy3a1-glibc-2.32/lib'
    libpth= 
    libs=-lpthread -ldl -lm -lcrypt -lutil -lc
    perllibs=-lpthread -ldl -lm -lcrypt -lutil -lc
    libc=
    so=so
    useshrplib=true
    libperl=libperl.so
    gnulibc_version='2.32'
  Dynamic Linking:
    dlsrc=dl_dlopen.xs
    dlext=so
    d_dlsymun=undef
    ccdlflags='-Wl,-E -Wl,-rpath,/nix/store/hicwxzmr2g0n4vbsrknv8hgmyhb5i8bs-perl-5.33.3/lib/perl5/5.33.3/x86_64-linux-thread-multi/CORE'
    cccdlflags='-fPIC'
    lddlflags='-shared -O2 -L/nix/store/bdf8iipzya03h2amgfncqpclf6bmy3a1-glibc-2.32/lib -fstack-protector-strong'


Characteristics of this binary (from libperl): 
  Compile-time options:
    HAS_TIMES
    MULTIPLICITY
    PERLIO_LAYERS
    PERL_COPY_ON_WRITE
    PERL_DONT_CREATE_GVSV
    PERL_IMPLICIT_CONTEXT
    PERL_MALLOC_WRAP
    PERL_OP_PARENT
    PERL_PRESERVE_IVUV
    PERL_USE_DEVEL
    USE_64_BIT_ALL
    USE_64_BIT_INT
    USE_ITHREADS
    USE_LARGE_FILES
    USE_LOCALE
    USE_LOCALE_COLLATE
    USE_LOCALE_CTYPE
    USE_LOCALE_NUMERIC
    USE_LOCALE_TIME
    USE_PERLIO
    USE_PERL_ATOF
    USE_REENTRANT_API
    USE_THREAD_SAFE_LOCALE
  Built under linux
  Compiled at Oct 20 2020 19:49:48
  %ENV:
    PERL5LIB="/nix/store/hicwxzmr2g0n4vbsrknv8hgmyhb5i8bs-perl-5.33.3/lib/perl5/site_perl:/nix/store/hicwxzmr2g0n4vbsrknv8hgmyhb5i8bs-perl-5.33.3/lib/perl5/site_perl"
  @INC:
    /nix/store/hicwxzmr2g0n4vbsrknv8hgmyhb5i8bs-perl-5.33.3/lib/perl5/site_perl/5.33.3/x86_64-linux-thread-multi
    /nix/store/hicwxzmr2g0n4vbsrknv8hgmyhb5i8bs-perl-5.33.3/lib/perl5/site_perl/5.33.3
    /nix/store/hicwxzmr2g0n4vbsrknv8hgmyhb5i8bs-perl-5.33.3/lib/perl5/site_perl
    /nix/store/hicwxzmr2g0n4vbsrknv8hgmyhb5i8bs-perl-5.33.3/lib/perl5/site_perl/5.33.3/x86_64-linux-thread-multi
    /nix/store/hicwxzmr2g0n4vbsrknv8hgmyhb5i8bs-perl-5.33.3/lib/perl5/site_perl/5.33.3
    /nix/store/hicwxzmr2g0n4vbsrknv8hgmyhb5i8bs-perl-5.33.3/lib/perl5/site_perl
    /nix/store/hicwxzmr2g0n4vbsrknv8hgmyhb5i8bs-perl-5.33.3/lib/perl5/site_perl/5.33.3/x86_64-linux-thread-multi
    /nix/store/hicwxzmr2g0n4vbsrknv8hgmyhb5i8bs-perl-5.33.3/lib/perl5/site_perl/5.33.3
    /nix/store/hicwxzmr2g0n4vbsrknv8hgmyhb5i8bs-perl-5.33.3/lib/perl5/5.33.3/x86_64-linux-thread-multi
    /nix/store/hicwxzmr2g0n4vbsrknv8hgmyhb5i8bs-perl-5.33.3/lib/perl5/5.33.3
```
Result of `nixpkgs-review pr 101336` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- perldevel
