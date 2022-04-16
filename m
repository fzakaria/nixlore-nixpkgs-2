From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some Octave packages fail to build ever since 7.1.0
Date: Sat, 16 Apr 2022 16:38:08 +0000
Message-ID: <168943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168943
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

`octave.pkgs.signal` fails similarly. The line that causes the failure according to my testing is:

https://github.com/NixOS/nixpkgs/blob/7392416a539344c3b3d19c7e6cb7f4e6f49f72aa/pkgs/development/interpreters/octave/build-octave-package.nix#L115

A list of some packages that didn't break:

1. `octave.pkgs.netcdf`
2. `octave.pkgs.symbolic`
3. `octave.pkgs.control`

Could be this is an upstream issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168943
