From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyway: 7.5.2 -> 7.5.3
Date: Fri, 12 Feb 2021 11:44:54 +0000
Message-ID: <112887.c778147390@nixpkgs.nixlore.dev>
In-Reply-To: <112887@nixpkgs.nixlore.dev>
References: <112887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112887#issuecomment-778147390
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112887` at 6181c9ab run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- flyway <https://gist.github.com/691b7669df25792a2dfc656c00c624d6>

  2 suggestions:

- warning: attribute-typo <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md>

A likely typo in `dontStrip` argument was found, did you mean `dontFixup`?

Near pkgs/development/tools/flyway/default.nix:14:7:
```
   |
14 |       dontStrip = true;
   |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/flyway/default.nix:15:7:
```
   |
15 |       installPhase = ''
   |       ^
```
