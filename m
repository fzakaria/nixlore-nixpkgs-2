From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gopass-jsonapi: init at 1.11.1
Date: Wed, 17 Feb 2021 01:24:54 +0000
Message-ID: <113273.c780230332@nixpkgs.nixlore.dev>
In-Reply-To: <113273@nixpkgs.nixlore.dev>
References: <113273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113273#issuecomment-780230332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113273` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- gopass-jsonapi

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

gopass-jsonapi:

error: no-flags-array
`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/security/gopass/jsonapi.nix:29:3:
```
   |
29 |   buildFlagsArray = [ "-ldflags=-s -w -X main.version=${version} -X main.commit=${src.rev}" ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md
Unused argument: `stdenv`.
Near pkgs/tools/security/gopass/jsonapi.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
