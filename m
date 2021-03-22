From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nco: 4.9.7 -> 4.9.8
Date: Mon, 22 Mar 2021 13:17:50 +0000
Message-ID: <117221.c804053509@nixpkgs.nixlore.dev>
In-Reply-To: <117221@nixpkgs.nixlore.dev>
References: <117221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117221#issuecomment-804053509
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117221` at 4d529b8c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- nco

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

antlr is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/nco/default.nix:8:3:
```
  |
8 |   buildInputs = [ netcdf netcdfcxx4 gsl udunits antlr curl coreutils ];
  |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/nco/default.nix:26:5:
```
   |
26 |     license = lib.licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 117221` at 4d529b8c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- nco <https://gist.github.com/99234ce22e2b31663d7a61c9a97cc66d>

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

antlr is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/nco/default.nix:8:3:
```
  |
8 |   buildInputs = [ netcdf netcdfcxx4 gsl udunits antlr curl coreutils ];
  |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/nco/default.nix:26:5:
```
   |
26 |     license = lib.licenses.gpl3;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
