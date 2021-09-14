From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.3.1 -> 3.3.2
Date: Tue, 14 Sep 2021 09:33:16 +0000
Message-ID: <137774.c918982786@nixpkgs.nixlore.dev>
In-Reply-To: <137774@nixpkgs.nixlore.dev>
References: <137774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137774#issuecomment-918982786
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137774` at 5c133e0a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- grass
- python38Packages.pygmt
- python39Packages.pygmt
- qlandkartegt

  3 packages failed to build:

- openspace <https://gist.github.com/7b647179cc284a72f28bd5f916d1eb6c>
- python39Packages.cartopy <https://gist.github.com/f3ff109fabe18eb5772607af08f4abf5>
- python39Packages.osmnx <https://gist.github.com/9fed34512af11d7082f82ad1e36ff605>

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

  5 packages built successfully:

- gdal (python39Packages.gdal)
- mapproxy
- python38Packages.gdal
- python38Packages.worldengine
- pytrainer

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

--------

Result of `nixpkgs-review pr 137774` at 5c133e0a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- grass

  1 package failed to build:

- openspace <https://gist.github.com/1e9576e2ace9a0c1a64939bb2ba9614f>

  27 packages skipped due to time constraints:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cloudcompare
- gmt
- gplates
- libLAS
- mapnik
- merkaartor
- openorienteering-mapper
- osmscout-server
- paraview
- ...

  10 packages built successfully:

- gdal (python39Packages.gdal)
- mapproxy
- python38Packages.cartopy
- python38Packages.gdal
- python38Packages.osmnx
- python39Packages.cartopy
- python39Packages.osmnx
- worldengine-cli (python39Packages.worldengine)
- pytrainer
- udig

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

python3.pkgs.wrapPython is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/gdal/default.nix:23:3:
```
   |
23 |   buildInputs = [
   |   ^
```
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
