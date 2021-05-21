From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebar3: 3.15.1 -> 3.16.0
Date: Fri, 21 May 2021 17:12:42 +0000
Message-ID: <123906.c846112227@nixpkgs.nixlore.dev>
In-Reply-To: <123906@nixpkgs.nixlore.dev>
References: <123906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123906#issuecomment-846112227
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123906` at 424212d2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- lfe_1_2

  5 packages built successfully:

- elixir_ls
- erlang-ls
- lfe (lfe_1_3)
- rebar3
- relxExe

--------

Result of `nixpkgs-review pr 123906` at 424212d2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- lfe_1_2

  5 packages built successfully:

- elixir_ls
- erlang-ls
- lfe (lfe_1_3)
- rebar3
- relxExe

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/build-managers/rebar3/default.nix:40:5:
```
   |
40 |     buildPhase = ''
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/tools/build-managers/rebar3/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchpatch,
  |                                 ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/rebar3/default.nix:44:5:
```
   |
44 |     installPhase = ''
   |     ^
```
