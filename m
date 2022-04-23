From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vigra: fix build in enblend-enfuse-4.2
Date: Sat, 23 Apr 2022 16:50:02 +0000
Message-ID: <169969.c1107533180@nixpkgs.nixlore.dev>
In-Reply-To: <169969@nixpkgs.nixlore.dev>
References: <169969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169969#issuecomment-1107533180
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 169969` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages built:

- digikam
- enblend-enfuse
- hugin
- saga
- vigra

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

digikam:

got build log for '/nix/store/b29r42dalj2ly0qhs25j3wwhryrqiw1h-digikam-7.4.0' from 'daemon'
When evaluating attribute ‘digikam’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/graphics/digikam/default.nix:131:3:
```
    |
131 |   meta = with lib; {
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: unclear-gpl
`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/graphics/digikam/default.nix:133:5:
```
    |
133 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: build-tools-in-build-inputs
bison is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/graphics/digikam/default.nix:67:3:
```
   |
67 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: build-tools-in-build-inputs
flex is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/graphics/digikam/default.nix:67:3:
```
   |
67 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
