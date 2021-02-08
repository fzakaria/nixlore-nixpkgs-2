From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brscan4: 0.4.8-1 -> 0.4.9-1
Date: Mon, 08 Feb 2021 15:50:50 +0000
Message-ID: <112408.c775245001@nixpkgs.nixlore.dev>
In-Reply-To: <112408@nixpkgs.nixlore.dev>
References: <112408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112408#issuecomment-775245001
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112408` at c6ce4e1e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- brscan4 <https://gist.github.com/f20ede3a997b53e89377353a7edaa2ea>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/graphics/sane/backends/brscan4/default.nix:47:3:
```
   |
47 |   installPhase = with lib; ''
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/graphics/sane/backends/brscan4/default.nix:36:3:
```
   |
36 |   patchPhase = ''
   |   ^
```
