From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] perlPackages.Mojolicious: 8.71 -> 9.10
Date: Tue, 23 Feb 2021 15:42:38 +0000
Message-ID: <114065.c784294394@nixpkgs.nixlore.dev>
In-Reply-To: <114065@nixpkgs.nixlore.dev>
References: <114065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114065#issuecomment-784294394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on darwin:

```
these derivations will be built:
  /nix/store/03fya32xj5xabcx1vm3jgfln9f8wdnqa-perl5.30.3-PerlIO-Layers-0.012.drv
  /nix/store/jgp1awb3pig04nv0x2l95sf2rvq8yhh6-perl5.30.3-File-Map-0.67.drv
  /nix/store/ccfalyrz19fkwzssv4hskz3f416c486m-perl5.30.3-Mojolicious-Plugin-Status-1.12.drv
building '/nix/store/03fya32xj5xabcx1vm3jgfln9f8wdnqa-perl5.30.3-PerlIO-Layers-0.012.drv'...
unpacking sources
unpacking source archive /nix/store/qxiwa8vhg4lvfbmsqvf2fvabsdn00rql-PerlIO-Layers-0.012.tar.gz
source root is PerlIO-Layers-0.012
setting SOURCE_DATE_EPOCH to timestamp 1581985836 of file PerlIO-Layers-0.012/xt/author/pod-syntax.t
patching sources
configuring
patching ./t/10-basics.t...
patching ./xt/author/pod-syntax.t...
no configure script, doing nothing
building
ld: unknown option: -mmacosx-version-min=10.12
Warning: ExtUtils::CBuilder not installed or no compiler detected
Proceeding with configuration, but compilation may fail during Build

Created MYMETA.yml and MYMETA.json
Creating new 'Build' script for 'PerlIO-Layers' version '0.012'
Building PerlIO-Layers
Error: no compiler detected to compile 'lib/PerlIO/Layers.c'.  Aborting
builder for '/nix/store/03fya32xj5xabcx1vm3jgfln9f8wdnqa-perl5.30.3-PerlIO-Layers-0.012.drv' failed with exit code 255
cannot build derivation '/nix/store/jgp1awb3pig04nv0x2l95sf2rvq8yhh6-perl5.30.3-File-Map-0.67.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ccfalyrz19fkwzssv4hskz3f416c486m-perl5.30.3-Mojolicious-Plugin-Status-1.12.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ccfalyrz19fkwzssv4hskz3f416c486m-perl5.30.3-Mojolicious-Plugin-Status-1.12.drv' failed
```
