From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbeans: 12.2 -> 12.3
Date: Wed, 17 Mar 2021 10:09:42 +0000
Message-ID: <116586.c800959627@nixpkgs.nixlore.dev>
In-Reply-To: <116586@nixpkgs.nixlore.dev>
References: <116586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116586#issuecomment-800959627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116586` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- netbeans

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

netbeans:

warning: build-tools-in-build-inputs
unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/editors/netbeans/default.nix:60:3:
```
   |
60 |   buildInputs = [ perl python unzip libicns imagemagick ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
