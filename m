From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: pre20210317_8a5203d -> pre20210326_dd77f71
Date: Sat, 27 Mar 2021 23:12:27 +0000
Message-ID: <117758.c808815531@nixpkgs.nixlore.dev>
In-Reply-To: <117758@nixpkgs.nixlore.dev>
References: <117758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117758#issuecomment-808815531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 117758` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build and already failed to build on hydra master:

- nix-direnv: log was empty
- nix-update: log was empty
- nixFlakes: log was empty
- (nixUnstable): log was empty
- nixpkgs-review: log was empty

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

nix-direnv:

warning: unused-argument
Unused argument: `nix`.
Near pkgs/tools/misc/nix-direnv/default.nix:1:42:
```
  |
1 | { lib, stdenv, fetchFromGitHub, gnugrep, nix, nixFlakes }:
  |                                          ^
```
nixFlakes:

warning: EvalError
Cannot evaluate attribute ‘nixFlakes’ in ‘/nix/store/9gkmjiagjd7gyhr7s2kdwfrlpi1yavbl-nixpkgs’.

---

I think most build failures are because I do not have big-parallel as a build feature set and rustc needs to be build...
