From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brscan4: 0.4.9-1 -> 0.4.10-1
Date: Sun, 18 Apr 2021 18:10:38 +0000
Message-ID: <119818.c822034831@nixpkgs.nixlore.dev>
In-Reply-To: <119818@nixpkgs.nixlore.dev>
References: <119818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119818#issuecomment-822034831
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119818` at f907aadb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- brscan4

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/graphics/sane/backends/brscan4/default.nix:46:3:
```
   |
46 |   installPhase = with lib; ''
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/graphics/sane/backends/brscan4/default.nix:35:3:
```
   |
35 |   patchPhase = ''
   |   ^
```
