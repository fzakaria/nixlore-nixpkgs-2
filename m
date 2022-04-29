From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: 1.10.10 -> 1.10.11
Date: Fri, 29 Apr 2022 10:16:24 +0000
Message-ID: <170701.c1113143516@nixpkgs.nixlore.dev>
In-Reply-To: <170701@nixpkgs.nixlore.dev>
References: <170701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170701#issuecomment-1113143516
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 170701` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- element-desktop
- element-desktop-wayland

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

element-desktop:

got build log for '/nix/store/44jcsxf3533ssf24nxpzlx72ydvhsdga-element-desktop-1.10.11' from 'daemon'
When evaluating attribute ‘element-desktop’:
warning: build-tools-in-build-inputs
rsync is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix:310:7:
```
    |
310 |       buildInputs = [ yarn nodejs rsync ] ++ extraBuildInputs;
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: build-tools-in-build-inputs
yarn is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix:310:7:
```
    |
310 |       buildInputs = [ yarn nodejs rsync ] ++ extraBuildInputs;
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
