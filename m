From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebar3: 3.14.4 -> 3.15.1
Date: Sat, 08 May 2021 16:46:33 +0000
Message-ID: <122206.c835425824@nixpkgs.nixlore.dev>
In-Reply-To: <122206@nixpkgs.nixlore.dev>
References: <122206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122206#issuecomment-835425824
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122206` at 0afb9ad0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- lfe_1_2

  4 packages built successfully:

- elixir_ls
- lfe (lfe_1_3)
- rebar3
- relxExe

--------

Result of `nixpkgs-review pr 122206` at 0afb9ad0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- lfe_1_2

  4 packages built successfully:

- elixir_ls
- lfe (lfe_1_3)
- rebar3
- relxExe

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/rebar3/default.nix:49:3:
```
   |
49 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/build-managers/rebar3/default.nix:45:3:
```
   |
45 |   buildPhase = ''
   |   ^
```
