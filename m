From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octave: 6.4.0 -> 7.1.0
Date: Fri, 15 Apr 2022 11:05:31 +0000
Message-ID: <167900.c1100041649@nixpkgs.nixlore.dev>
In-Reply-To: <167900@nixpkgs.nixlore.dev>
References: <167900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167900#issuecomment-1100041649
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KarlJoad Have you noticed some packages are broken ever since this update? 

This line seem to fail:

https://github.com/NixOS/nixpkgs/blob/7392416a539344c3b3d19c7e6cb7f4e6f49f72aa/pkgs/development/interpreters/octave/build-octave-package.nix#L115

For example:

```
$ nix build -Lf. octave.pkgs.io
octave> Sourcing write-required-octave-packages-hook.sh
octave> Using writeRequiredOctavePackagesPhase
octave> unpacking sources
octave> unpacking source archive /nix/store/zh1w2v3fh79hrkx0cx37a1a48hvwhjiy-io-2.6.3.tar.gz
octave> source root is io-2.6.3
octave> setting SOURCE_DATE_EPOCH to timestamp 1604255252 of file io-2.6.3/src/octave_4_2_co
octave> patching sources
octave> building
octave> error: unlink: operation failed: No such file or directory
octave> error: called from
octave>     build at line 80 column 7
octave>     pkg at line 720 column 7
```

I failed to figure out what is this `unlink` failure.
