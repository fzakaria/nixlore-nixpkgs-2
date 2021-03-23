From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Tue, 23 Mar 2021 01:15:47 +0000
Message-ID: <114449.c804510781@nixpkgs.nixlore.dev>
In-Reply-To: <114449@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#issuecomment-804510781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114449` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages built:

- gambit
- gambit-unstable
- gerbil
- gerbil-unstable
- glow-lang

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

gambit:

warning: attribute-typo
A likely typo in `git-version` argument was found, did you mean `version`?

Near pkgs/development/compilers/gambit/build.nix:25:10:
```
   |
25 |   inherit src version git-version;
   |          ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gambit/gambit-support.nix:35:5:
```
   |
35 |     license     = licenses.lgpl21; # dual, also asl20
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/local/opt/openssl@1.1' doesn't match anything in file 'config.status'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
