From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build Perl with GDBM
Date: Mon, 25 Oct 2021 19:31:59 +0000
Message-ID: <142105.c951242048@nixpkgs.nixlore.dev>
In-Reply-To: <142105@nixpkgs.nixlore.dev>
References: <142105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142105#issuecomment-951242048
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I don't know a fix yet, but what I figured out is that the problem might lie in https://github.com/Perl-Toolchain-Gang/ExtUtils-MakeMaker not finding the static `libgdbm.a` library. Here's a short summary of how I got to that:

During configuring, perl gives this suspicious output:
```
Checking which libraries are available ... -lm -lcrypt -lpthread -lgdbm -ldl -lgdbm_compat
Checking which libs to use for perl ... -lm -lcrypt -lpthread -ldl
```

The `gdbm` library is being removed from there, but if we look at the source we can find [this explanation](https://github.com/Perl/perl5/blob/7ab87c659307da75dc357c899b32dce31a1c6c02/Configure#L24374-L24391):

> Remove libraries needed only for extensions. The appropriate ext/Foo/Makefile.PL will add them back in, if necessary.

So let's look at the [`Makefile.PL`](https://github.com/Perl/perl5/blob/7ab87c659307da75dc357c899b32dce31a1c6c02/ext/GDBM_File/Makefile.PL) for the gdbm extension:
```perl
WriteMakefile(
    NAME => 'GDBM_File',
    LIBS => ["-lgdbm", "-ldbm"],
    XSPROTOARG => '-noprototypes', 		# XXX remove later?
    VERSION_FROM => 'GDBM_File.pm',
    realclean => {FILES=> 'const-c.inc const-xs.inc'},
    XS_VERSION => eval MM->parse_version('GDBM_File.pm'), #silence warnings if we are a dev release
);
```

Indeed `gdbm` is being passed there. Okay, but how does the resulting `Makefile` actually look? So I built a normal `perl` with `nix-build -A perl --check -K`, such that the build directory is being output at the end. Similarly, `nix-build -A pkgsStatic.perl -K` for the static version. Comparing the `perl-5.34.0/ext/GDBM_File/Makefile` from both build directories shows this main difference:

Normal perl:
```Makefile
# --- MakeMaker const_loadlibs section:

# GDBM_File might depend on some other libraries:
# See ExtUtils::Liblist for details
#
EXTRALIBS = -lgdbm
LDLOADLIBS = -lgdbm
BSLOADLIBS = 
LD_RUN_PATH = /nix/store/rd85jfkadh7s4sdrqmr6rjif2y53pr8h-gdbm-1.20/lib
```

Static perl:
```Makefile
# --- MakeMaker const_loadlibs section:

# GDBM_File might depend on some other libraries:
# See ExtUtils::Liblist for details
#



```

So indeed it looks like the `gdbm` flag from `Makefile.PL` didn't make it in any way to the `Makefile` during generation.
