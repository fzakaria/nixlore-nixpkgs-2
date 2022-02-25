From: "drmrcol" <drmrcol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `emacsPackages.map` fails due to hash mismatch
Date: Fri, 25 Feb 2022 16:49:49 +0000
Message-ID: <161544.c1051019687@nixpkgs.nixlore.dev>
In-Reply-To: <161544@nixpkgs.nixlore.dev>
References: <161544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161544#issuecomment-1051019687
X-GitHub-Login: drmrcol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres , perhaps I misunderstand something, but if I look at your branch that you are trying to merge, it has the wrong hash for `emacsPackages.map`. Could you confirm? If yes, the your MR will not fix the problem, right?

1. Original error message

```
hash mismatch in fixed-output derivation '/nix/store/840nz9r58dw9nqqnp14x8pcfkhmic3k8-map-3.2.1.tar':
  wanted: sha256:1vy231m2fm5cgz5nib14ib7ifprajhnbmzf6x4id48h2491m1n24
  got:    sha256:1zj0y3nvkrd2v43za214xr3h9z6wyp7r5s6nf5g1pj272yb871d1
```
2. Hash in your branch: `1vy231m2fm5cgz5nib14ib7ifprajhnbmzf6x4id48h2491m1n24` which is different from "got"

https://github.com/AndersonTorres/nixpkgs/blob/nixos-21.11/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix#L2339
