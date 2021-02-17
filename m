From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ashuffle: 3.4.0 -> 3.10.1
Date: Wed, 17 Feb 2021 23:21:42 +0000
Message-ID: <113413.c780919275@nixpkgs.nixlore.dev>
In-Reply-To: <113413@nixpkgs.nixlore.dev>
References: <113413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113413#issuecomment-780919275
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113413` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- ashuffle

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

ashuffle:

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/applications/audio/ashuffle/default.nix:24:3:
```
   |
24 |   nativeBuildInputs = [ cmake pkg-config meson ninja ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md

@tcbravo please take a look at the suggestion.
