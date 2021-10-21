From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.ModuleBuild: fix cross compilation
Date: Thu, 21 Oct 2021 02:46:56 +0000
Message-ID: <142349.c948205337@nixpkgs.nixlore.dev>
In-Reply-To: <142349@nixpkgs.nixlore.dev>
References: <142349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142349#issuecomment-948205337
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so problem moves from not having to check `$File::Temp::VERSION` to the _lack of dynamic loading_ for our cross-compiled Perl, noting that `Attempt to reload Scalar/Util.pm aborted` error - given a `postPatch` like this:

```nix
    postPatch = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
      sed -i '/File::Temp/d' Build.PL
      perl -MScalar::Util -E 'say qw(ok)'
    '';
```

We'd see this result:

```
$ nix-build -A pkgsCross.aarch64-multiplatform.perlPackages.ModuleBuild
this derivation will be built:
  /nix/store/lp1crvhc0phhl350sfnk2nm2gz3zl70v-perl5.34.0-Module-Build-aarch64-unknown-linux-gnu-0.4231.drv
building '/nix/store/lp1crvhc0phhl350sfnk2nm2gz3zl70v-perl5.34.0-Module-Build-aarch64-unknown-linux-gnu-0.4231.drv'...
unpacking sources
unpacking source archive /nix/store/pm54fbqaak7i30i6axai653vs487rfal-Module-Build-0.4231.tar.gz
source root is Module-Build-0.4231
setting SOURCE_DATE_EPOCH to timestamp 1580284283 of file Module-Build-0.4231/t/xs.t
patching sources
Can't load module List::Util, dynamic loading not available in this perl.
  (You may need to build a new perl executable which either supports
  dynamic loading or has the List::Util module statically linked into it.)
 at /nix/store/98rdfdqc7kax6ipm1jrmyqiacc7264vp-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/Scalar/Util.pm line 23.
Compilation failed in require at /nix/store/98rdfdqc7kax6ipm1jrmyqiacc7264vp-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/Scalar/Util.pm line 23.
Compilation failed in require.
BEGIN failed--compilation aborted.
error: builder for '/nix/store/lp1crvhc0phhl350sfnk2nm2gz3zl70v-perl5.34.0-Module-Build-aarch64-unknown-linux-gnu-0.4231.drv' failed with exit code 255
```

(Apparently we can't load other dynamic modules like `Fcntl` as well.)

Also discovered alongside this is the cause why we're not seeing `$File::Temp::VERSION` - it is being [stubbed in perl-cross](https://github.com/arsv/perl-cross/blob/master/cnf/stub/File/Temp.pm) which certainly doesn't have that variable defined.

Back to this, I understand we're not doing the equivalent of `./Configure --all-static` (or setting `-Uusedl`) as I also checked the `config_args` via this cross-compiled `perl -V`, so I'm not sure if there's a bug here or in perl-cross:

```
Summary of my perl5 (revision 5 version 34 subversion 0) configuration:
   
  Platform:
    osname=linux
    osvers=current
    archname=aarch64-linux
    uname=''
    config_args='--prefix=/nix/store/98rdfdqc7kax6ipm1jrmyqiacc7264vp-perl-5.34.0-aarch64-unknown-linux-gnu -Dlibpth="" -Dglibpth="" -Ddefault_inc_excludes_dot -Uinstallusrbinperl -Dinstallstyle=lib/perl5 -Dlocincpth=/no-such-path/include -Dloclibpth=/nix/store/nrwmkyqhqczn61zrb3z05k31nnkqjqyb-glibc-aarch64-unknown-linux-gnu-2.33-50/lib -Dusethreads --build=x86_64-unknown-linux-gnu --host=aarch64-unknown-linux-gnu --target=aarch64-unknown-linux-gnu --keeplog --mode=target --target=aarch64-unknown-linux-gnu --targetarch=aarch64-unknown-linux-gnu'
    hint=default
```
