From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: remove win64 workaround to fix aarch64-darwin
Date: Thu, 04 Mar 2021 01:38:21 +0000
Message-ID: <114530.c790215630@nixpkgs.nixlore.dev>
In-Reply-To: <114530@nixpkgs.nixlore.dev>
References: <114530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114530#issuecomment-790215630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114530` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- python37

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37:

warning: attribute-typo
A likely typo in `CPPFLAGS` argument was found, did you mean `CFLAGS` or `CXXFLAGS`?

Near pkgs/development/interpreters/python/cpython/default.nix:242:3:
```
    |
242 |   CPPFLAGS = concatStringsSep " " (map (p: "-I${getDev p}/include") buildInputs);
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
