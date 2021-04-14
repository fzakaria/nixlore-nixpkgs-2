From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igraph: 0.9.1 -> 0.9.2
Date: Wed, 14 Apr 2021 18:54:00 +0000
Message-ID: <119447.c819754749@nixpkgs.nixlore.dev>
In-Reply-To: <119447@nixpkgs.nixlore.dev>
References: <119447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119447#issuecomment-819754749
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119447` at 6f8f5e10 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.cozy <https://gist.github.com/f38bb9b83745f2b1b88db272aa3cdddf>
- python38Packages.kmapper <https://gist.github.com/ae729bfb23a3f064cfda6054403ea20c>
- python38Packages.python-igraph <https://gist.github.com/08c0905d8117df85d87b3a1fb73453a6>
- python38Packages.scikit-tda <https://gist.github.com/f6e01adc01f00458c2ba7e6cc7424469>

  5 packages built successfully:

- hal-hardware-analyzer
- igraph
- python39Packages.cozy
- python39Packages.kmapper
- python39Packages.python-igraph

  4 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

bison is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/igraph/default.nix:60:3:
```
   |
60 |   buildInputs = [
   |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/igraph/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

yacc is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/igraph/default.nix:60:3:
```
   |
60 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

flex is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/igraph/default.nix:60:3:
```
   |
60 |   buildInputs = [
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 119447` at 6f8f5e10 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- hal-hardware-analyzer
- igraph
- python38Packages.cozy
- python38Packages.kmapper
- python38Packages.python-igraph
- python38Packages.scikit-tda
- python39Packages.cozy
- python39Packages.kmapper
- python39Packages.python-igraph
