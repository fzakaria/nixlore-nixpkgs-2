From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq: 8.13+beta1 -> 8.13.0
Date: Mon, 01 Feb 2021 07:37:49 +0000
Message-ID: <109479.c770640853@nixpkgs.nixlore.dev>
In-Reply-To: <109479@nixpkgs.nixlore.dev>
References: <109479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109479#issuecomment-770640853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109479` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- coq_8_13

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

coq_8_13:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/bin/uname' doesn't match anything in file 'configure'
substituteStream(): WARNING: pattern '"md5 -q"' doesn't match anything in file 'configure.ml'
```
Please check the offending substituteInPlace for typos or changes in source.
When evaluating attribute ‘coq_8_13’:
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/science/logic/coq/default.nix:179:5:
```
    |
179 |     license = licenses.lgpl21;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
