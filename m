From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reaper: 6.21 -> 6.23
Date: Sun, 14 Feb 2021 07:49:44 +0000
Message-ID: <112064.c778741791@nixpkgs.nixlore.dev>
In-Reply-To: <112064@nixpkgs.nixlore.dev>
References: <112064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112064#issuecomment-778741791
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 112064` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- reaper

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

reaper:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/audio/reaper/default.nix:41:3:
```
   |
41 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Unused argument: `config`.
Near pkgs/applications/audio/reaper/default.nix:1:3:
```
  |
1 | { config, lib, stdenv
  |   ^
```
