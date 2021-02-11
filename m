From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picard-tools: 2.24.2 -> 2.25.0
Date: Thu, 11 Feb 2021 21:26:36 +0000
Message-ID: <112817.c777802684@nixpkgs.nixlore.dev>
In-Reply-To: <112817@nixpkgs.nixlore.dev>
References: <112817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112817#issuecomment-777802684
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112817` at d1067751 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- picard-tools <https://gist.github.com/fdb07a7a049eabceced8b5d5a08ef89c>

  2 suggestions:

- warning: attribute-typo <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md>

A likely typo in `phases` argument was found, did you mean `pname`, `name` or `patches`?

Near pkgs/applications/science/biology/picard-tools/default.nix:15:3:
```
   |
15 |   phases = [ "installPhase" ];
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/biology/picard-tools/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
