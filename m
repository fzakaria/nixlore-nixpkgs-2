From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: 327.0.0 -> 328.0.0
Date: Tue, 16 Feb 2021 23:31:04 +0000
Message-ID: <113336.c780185525@nixpkgs.nixlore.dev>
In-Reply-To: <113336@nixpkgs.nixlore.dev>
References: <113336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113336#issuecomment-780185525
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113336` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- google-cloud-sdk (google-cloud-sdk-gce)

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

google-cloud-sdk:

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/admin/google-cloud-sdk/default.nix:39:3:
```
   |
39 |   buildInputs = [ python makeWrapper ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
