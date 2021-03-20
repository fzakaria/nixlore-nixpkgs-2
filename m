From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwenhywfar: 5.4.1 -> 5.6.0, aqbanking: 6.2.5 -> 6.2.10
Date: Sat, 20 Mar 2021 18:51:43 +0000
Message-ID: <117041.c803444913@nixpkgs.nixlore.dev>
In-Reply-To: <117041@nixpkgs.nixlore.dev>
References: <117041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117041#issuecomment-803444913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 117041` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages built:

- aqbanking
- gnucash
- gwenhywfar
- kmymoney
- libchipcard

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

aqbanking:

warning: build-tools-in-build-inputs
libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/aqbanking/default.nix:26:3:
```
   |
26 |   buildInputs = [ gmp gwenhywfar libtool libxml2 libxslt xmlsec zlib ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
