From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.1.2 -> 3.2.2
Date: Mon, 15 Mar 2021 06:08:42 +0000
Message-ID: <116383.c799141484@nixpkgs.nixlore.dev>
In-Reply-To: <116383@nixpkgs.nixlore.dev>
References: <116383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116383#issuecomment-799141484
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116383` at 998d71b2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- openspace
- python38Packages.cartopy
- python38Packages.pygmt
- python39Packages.cartopy
- python39Packages.pygmt
- qlandkartegt

  7 packages failed to build (new failures):

- gdal <https://gist.github.com/ffb30b93243667fae1292a788e7a29bf> (python38Packages.gdal)
- libLAS <https://gist.github.com/9dd7ed8e3791fb58e8e016ef04661cbe>
- mapproxy <https://gist.github.com/63d3e1f3c3da78bb5951c8e70a967806>
- openorienteering-mapper <https://gist.github.com/7c2c3ed0b94d2cf0cd3b3df3bcb1ea03>
- worldengine-cli <https://gist.github.com/47f0a0ace851f232827994582469f277> (python38Packages.worldengine)
- python39Packages.gdal <https://gist.github.com/ce723720aee8884ee02a90fac2f64ef3>
- python39Packages.worldengine <https://gist.github.com/3d435d48bb4961b2fd9d3843d14bf86e>

  18 packages skipped due to time constraints:

- cloudcompare
- gplates
- grass
- mapnik
- merkaartor
- mysql-workbench
- osmscout-server
- paraview
- pdal
- perl530Packages.Tirex
- ...

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

python3.pkgs.wrapPython is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/gdal/default.nix:23:3:
```
   |
23 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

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
