From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: remove unzip where not needed
Date: Tue, 11 May 2021 14:42:23 +0000
Message-ID: <122580.c838599027@nixpkgs.nixlore.dev>
In-Reply-To: <122580@nixpkgs.nixlore.dev>
References: <122580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122580#issuecomment-838599027
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122580` at 5e5e908f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- jboss
- monodevelop
- python38Packages.geopandas
- python38Packages.osmnx
- python39Packages.geopandas
- python39Packages.osmnx
- split2flac
- torchat
- voxelands

  7 packages failed to build:

- ib-controller <https://gist.github.com/1d0eb5c326f65ba841ed331a5c49c818>
- jvmci8 <https://gist.github.com/e07b134a160b4a8112c5082d20215a20>
- python38Packages.cartopy <https://gist.github.com/a1106a00aaf1db809564da275aeb324a>
- python38Packages.fiona <https://gist.github.com/bc3e52398d3c7bd204134cd81207e012>
- python39Packages.cartopy <https://gist.github.com/5b2d09ddfc648fd1036cee4159a23674>
- python39Packages.fiona <https://gist.github.com/7efdcb3598edd635827747e69ab8b39a>
- roslyn <https://gist.github.com/7f9b5ff5508b7fecf04adc665ad992d9>

  16 packages skipped due to time constraints:

- btcpayserver
- flacon
- fsharp41
- herqq (libsForQt5.herqq ,libsForQt515.herqq ,plasma5Packages.herqq)
- minetest (minetestclient_5)
- minetestclient_4
- minetestserver_4
- minetestserver_5
- msbuild
- nbxplorer
- ...

  23 packages built successfully:

- atari800
- crip
- debian-devscripts
- foo2zjs
- gdal_2
- git-fast-export
- irrlicht
- jscoverage
- libsForQt512.herqq
- libsForQt514.herqq
- mercurial_4
- mx
- mygui
- openexrid-unstable
- openfx
- openvdb
- patool (python38Packages.patool)
- portmod
- python38Packages.python-simple-hipchat (python38Packages.python_simple_hipchat)
- python39Packages.patool
- python39Packages.python-simple-hipchat (python39Packages.python_simple_hipchat)
- vorbisgain
- zpaq

  15 suggestions:

- warning: unused-argument

Unused argument: `autoconf`.
Near pkgs/development/tools/misc/jscoverage/default.nix:1:3:
```
  |
1 | { autoconf, fetchurl, makedepend, perl, python3, lib, stdenv, unzip, zip }:
  |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/libraries/openfx/default.nix:18:3:
```
   |
18 |   buildPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `unzip`.
Near pkgs/tools/archivers/zpaq/default.nix:1:39:
```
  |
1 | { lib, stdenv, fetchFromGitHub, perl, unzip }:
  |                                       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/misc/jscoverage/default.nix:12:5:
```
   |
12 |     ./jsfalse_to_null.patch
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/misc/jscoverage/default.nix:26:3:
```
   |
26 |   meta = {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/openfx/default.nix:23:3:
```
   |
23 |   installPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/python-simple-hipchat/default.nix:13:3:
```
   |
13 |   meta = with lib; {
   |   ^
```
- warning: unused-argument

Unused argument: `unzip`.
Near pkgs/development/libraries/openfx/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, unzip }:
  |                                 ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/tools/misc/jscoverage/default.nix:51:5:
```
   |
51 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/roslyn/default.nix:100:3:
```
    |
100 |   installPhase = ''
    |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/python-simple-hipchat/default.nix:14:0:
```
   |
14 |     description = "Easy peasy wrapper for HipChat's v1 API";
   | ^
```
- warning: unused-argument

Unused argument: `makedepend`.
Near pkgs/development/tools/misc/jscoverage/default.nix:1:23:
```
  |
1 | { autoconf, fetchurl, makedepend, perl, python3, lib, stdenv, unzip, zip }:
  |                       ^
```
- warning: unused-argument

Unused argument: `unzip`.
Near pkgs/development/python-modules/python-simple-hipchat/default.nix:2:3:
```
  |
2 | , unzip }:
  |   ^
```
- warning: unused-argument

Unused argument: `dotnetPackages`.
Near pkgs/development/compilers/roslyn/default.nix:7:3:
```
  |
7 | , dotnetPackages
  |   ^
```
- warning: unused-argument

Unused argument: `unzip`.
Near pkgs/development/tools/misc/jscoverage/default.nix:1:63:
```
  |
1 | { autoconf, fetchurl, makedepend, perl, python3, lib, stdenv, unzip, zip }:
  |                                                               ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
