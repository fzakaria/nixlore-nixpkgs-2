From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pritunl-ssh: init at 1.0.1674.4
Date: Wed, 17 Feb 2021 10:34:30 +0000
Message-ID: <113112.c780462922@nixpkgs.nixlore.dev>
In-Reply-To: <113112@nixpkgs.nixlore.dev>
References: <113112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113112#issuecomment-780462922
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113112` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- pritunl-ssh

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

pritunl-ssh:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/pritunl-ssh/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
