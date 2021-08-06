From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdal: 3.2.2 -> 3.3.1
Date: Fri, 06 Aug 2021 07:32:38 +0000
Message-ID: <132852.c894065730@nixpkgs.nixlore.dev>
In-Reply-To: <132852@nixpkgs.nixlore.dev>
References: <132852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132852#issuecomment-894065730
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132852` at 039d5b0c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- grass

  17 packages failed to build:

- gdal <https://gist.github.com/d2dd0892ad69bb08f4398df82a700d4c> (python39Packages.gdal)
- gmt <https://gist.github.com/7586258b74f3184ab0e46507003286ec>
- libLAS <https://gist.github.com/34e530f8bdc3abe7b095133560d7d61c>
- mapproxy <https://gist.github.com/971616d7c16bc32772f686c5b75a9992>
- openspace <https://gist.github.com/91d38e10bc442e9fd85f90d690fdd819>
- python38Packages.fiona <https://gist.github.com/c1035a7366023d4023d2e9a070514b1e>
- python38Packages.gdal <https://gist.github.com/5a9bb2aa6a6f8607ebb6c97e536fe03d>
- python38Packages.geopandas <https://gist.github.com/7eb9f300b9017303fc3b5f1fce3994fa>
- python38Packages.osmnx <https://gist.github.com/808bdad60226e4f2cf63f9268102cdaa>
- python38Packages.pygmt <https://gist.github.com/37b3111c45bcbf31c9f92f3955de060f>
- python39Packages.cartopy <https://gist.github.com/9536be303817d83f44114060adf57677>
- python39Packages.fiona <https://gist.github.com/96dfc2f79414d4adfef20b5b9bc72347>
- python39Packages.geopandas <https://gist.github.com/1ba7fe622330866d65cefdb6ad281689>
- python39Packages.osmnx <https://gist.github.com/84a57f954c56b742e0e51e16ab37244f>
- python39Packages.pygmt <https://gist.github.com/58b4e1075b764d6a7ee466fe5bd4f22b>
- pytrainer <https://gist.github.com/dc9b3a05472bee8ec872731a2ea0732c>
- udig <https://gist.github.com/d840a25bd4704b2b2759f07a32422ece>

  25 packages skipped due to time constraints:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cloudcompare
- gplates
- mapnik
- merkaartor
- openorienteering-mapper
- osmscout-server
- paraview
- pdal
- perl532Packages.Tirex
- ...

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/gdal/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchpatch, unzip, libjpeg, libtiff, zlib, postgresql
  |                                 ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

python3.pkgs.wrapPython is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/gdal/default.nix:23:3:
```
   |
23 |   buildInputs = [
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132852` at 039d5b0c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- grass
- python38Packages.pygmt
- python39Packages.pygmt
- qlandkartegt

  12 packages failed to build:

- gdal <https://gist.github.com/7a47b02429b3edfa7f38a8a39e3cca60> (python39Packages.gdal)
- mapproxy <https://gist.github.com/2c16193df828e66a23ab874304986b6d>
- openspace <https://gist.github.com/6b11cf5fac2fbcda365ea97f83808318>
- python38Packages.cartopy <https://gist.github.com/3832e445c94bbeacdd5db050b883bf13>
- python38Packages.fiona <https://gist.github.com/f04d4e528d5668584981a50ccfd71700>
- python38Packages.gdal <https://gist.github.com/09413d7edd1dfd7f18f7a556fdc540cd>
- python38Packages.geopandas <https://gist.github.com/7409b50916f09894a4e35605fbc86723>
- python39Packages.cartopy <https://gist.github.com/83d856dde1f4a6ff23c513de9f13855f>
- python39Packages.fiona <https://gist.github.com/f6ed22888555bfaf9dfd7bf81eab00b5>
- python39Packages.geopandas <https://gist.github.com/e83edcefff110ebbe8ff4f86c2fb0c60>
- worldengine-cli <https://gist.github.com/7a59d8217b62cd98861cf2178713ba9c> (python39Packages.worldengine)
- pytrainer <https://gist.github.com/67f63dd6c104331db457f9b07f874924>

  24 packages skipped due to time constraints:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cloudcompare
- gplates
- libLAS
- mapnik
- merkaartor
- openorienteering-mapper
- osmscout-server
- paraview
- pdal
- ...

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/gdal/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchpatch, unzip, libjpeg, libtiff, zlib, postgresql
  |                                 ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
