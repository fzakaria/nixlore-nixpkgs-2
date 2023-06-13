From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rage: fix hash
Date: Tue, 13 Jun 2023 05:49:26 +0000
Message-ID: <237480.c1588587079@nixpkgs.nixlore.dev>
In-Reply-To: <237480@nixpkgs.nixlore.dev>
References: <237480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237480#issuecomment-1588587079
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 237480` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- rage

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

rage:

got build log for '/nix/store/irw3crvwiywy6czwzcb2r9lai1xkyaz6-rage-0.9.2' from 'daemon'
When evaluating attribute ‘rage’:
warning: environment-variables-go-to-env
Environment variable `PKG_CONFIG_ALLOW_CROSS` should be moved to `env` attribute rather than being passed directly to ‘stdenv.mkDerivation’.

Near pkgs/build-support/rust/build-rust-package/default.nix:141:3:
```
    |
141 |   PKG_CONFIG_ALLOW_CROSS =
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/environment-variables-go-to-env.md
