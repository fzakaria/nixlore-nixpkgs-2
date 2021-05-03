From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc: 1.7.2 -> 1.8.0 (security)
Date: Mon, 03 May 2021 23:19:30 +0000
Message-ID: <121634.c831594833@nixpkgs.nixlore.dev>
In-Reply-To: <121634@nixpkgs.nixlore.dev>
References: <121634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121634#issuecomment-831594833
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121634` at dedb302a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- hedgedoc <https://gist.github.com/9102eb8411d00dfe065ad3142714c67b>

  4 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

rsync is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix:292:7:
```
    |
292 |       buildInputs = [ yarn nodejs rsync ] ++ extraBuildInputs;
    |       ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

yarn is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix:292:7:
```
    |
292 |       buildInputs = [ yarn nodejs rsync ] ++ extraBuildInputs;
    |       ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/servers/web-apps/hedgedoc/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchpatch, makeWrapper
  |                                 ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/web-apps/hedgedoc/default.nix:68:5:
```
   |
68 |     license = licenses.agpl3;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121634` at dedb302a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- hedgedoc <https://gist.github.com/68410c20c5151707da61c8f3989aaa1c>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
