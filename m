From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zap: 2.7.0 -> 2.10.0
Date: Thu, 18 Feb 2021 11:40:45 +0000
Message-ID: <113164.c781284152@nixpkgs.nixlore.dev>
In-Reply-To: <113164@nixpkgs.nixlore.dev>
References: <113164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113164#issuecomment-781284152
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113164` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- zap

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

zap:

A likely typo in `version_tag` argument was found, did you mean `version`?

Near pkgs/tools/networking/zap/default.nix:14:3:
```
   |
14 |   version_tag = "2010000";
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/zap/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
