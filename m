From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calamares: fix python modules
Date: Sun, 07 Mar 2021 19:21:11 +0000
Message-ID: <115344.c792336652@nixpkgs.nixlore.dev>
In-Reply-To: <115344@nixpkgs.nixlore.dev>
References: <115344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115344#issuecomment-792336652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115344` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- libsForQt512.kpmcore

1 package blacklisted:

- tests.nixos-functions.nixos-test

4 packages built:

- calamares
- libsForQt5.kpmcore (libsForQt515.kpmcore ,plasma5Packages.kpmcore)
- libsForQt514.kpmcore
- partition-manager

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

calamares:

warning: build-tools-in-build-inputs
util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/calamares/default.nix:18:3:
```
   |
18 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
