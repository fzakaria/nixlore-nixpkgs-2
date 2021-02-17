From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] carp: 0.3.0 -> 0.5.0
Date: Wed, 17 Feb 2021 12:45:50 +0000
Message-ID: <113376.c780532297@nixpkgs.nixlore.dev>
In-Reply-To: <113376@nixpkgs.nixlore.dev>
References: <113376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113376#issuecomment-780532297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113376` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- carp

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

carp:

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/haskell-modules/generic-builder.nix:308:3:
```
    |
308 |   buildInputs = otherBuildInputs ++ optionals (!isLibrary) propagatedBuildInputs;
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
