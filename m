From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authy: init at 1.8.3
Date: Wed, 17 Feb 2021 01:29:08 +0000
Message-ID: <113307.c780231785@nixpkgs.nixlore.dev>
In-Reply-To: <113307@nixpkgs.nixlore.dev>
References: <113307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113307#issuecomment-780231785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113307` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- authy

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

authy:

gcc-unwrapped is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/misc/authy/default.nix:51:10:
```
   |
51 |   inherit buildInputs pname version;
   |          ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
