From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Thu, 04 Nov 2021 16:33:13 +0000
Message-ID: <142602.c961214437@nixpkgs.nixlore.dev>
In-Reply-To: <142602@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#issuecomment-961214437
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsCross.aarch64-multiplatform.perlPackages.ModuleBuild` failure is weird
```
Attempt to reload Scalar/Util.pm aborted.
Compilation failed in require at /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/Data/Dumper.pm line 314.
Couldn't run Build.PL: No such file or directory at lib/Module/Build/Compat.pm line 341.
```

according to https://stackoverflow.com/a/62842326 its trying to load
`/nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/auto/List/Util/Util.so`
```
file /nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/auto/List/Util/Util.so
/nix/store/m02pdpvpfykm66bzs4y9acab37h4kwxi-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/auto/List/Util/Util.so: ELF 64-bit LSB shared object, ARM aarch64, version 1 (SYSV), dynamically linked, not stripped
```
