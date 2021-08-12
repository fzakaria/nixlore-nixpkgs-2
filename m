From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liberation-circuit: init at 1.3
Date: Thu, 12 Aug 2021 23:56:54 +0000
Message-ID: <133619.c898049448@nixpkgs.nixlore.dev>
In-Reply-To: <133619@nixpkgs.nixlore.dev>
References: <133619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133619#issuecomment-898049448
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133619` at 1da37310 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- liberation-circuit <https://gist.github.com/2df5a6c975eee01a5a56785f80689b8f>

  2 packages built successfully:

- allegro5
- dwarf-fortress-packages.dwarf-fortress-full

  3 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/allegro/5.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchpatch, texinfo, libXext, xorgproto, libX11
  |                                 ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/allegro/5.nix:21:3:
```
   |
21 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

cmake is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/allegro/5.nix:21:3:
```
   |
21 |   buildInputs = [
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133619` at 005f28ec run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- allegro5
- liberation-circuit
