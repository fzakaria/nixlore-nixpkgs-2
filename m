From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igraph: 0.8.5 -> 0.9.1
Date: Thu, 25 Mar 2021 00:38:19 +0000
Message-ID: <117512.c806273884@nixpkgs.nixlore.dev>
In-Reply-To: <117512@nixpkgs.nixlore.dev>
References: <117512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117512#issuecomment-806273884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 117512` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build and are new build failures:

- python38Packages.cozy: log was empty
- python38Packages.kmapper: log was empty
- python38Packages.python-igraph: log was empty
- python39Packages.cozy: log was empty
- python39Packages.kmapper: log was empty
- python39Packages.python-igraph: log was empty

2 packages built:

- hal-hardware-analyzer
- igraph

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

hal-hardware-analyzer:

warning: build-tools-in-build-inputs
qt5.wrapQtAppsHook is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix:25:3:
```
   |
25 |   buildInputs = [ qtbase qtsvg boost rapidjson igraph spdlog fmt graphviz wrapQtAppsHook z3 ]
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
