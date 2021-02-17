From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zasm: 4.2.6 -> 4.4.7, fix darwin build and cross-compilation
Date: Wed, 17 Feb 2021 19:38:49 +0000
Message-ID: <113402.c780802100@nixpkgs.nixlore.dev>
In-Reply-To: <113402@nixpkgs.nixlore.dev>
References: <113402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113402#issuecomment-780802100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113402` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- zasm

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

zasm:

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/development/compilers/zasm/default.nix:24:3:
```
   |
24 |   configurePhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/zasm/default.nix:35:3:
```
   |
35 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
