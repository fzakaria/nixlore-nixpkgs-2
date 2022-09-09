From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hydrus: 497 -> 500
Date: Fri, 09 Sep 2022 23:24:36 +0000
Message-ID: <190204.c1242553843@nixpkgs.nixlore.dev>
In-Reply-To: <190204@nixpkgs.nixlore.dev>
References: <190204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190204#issuecomment-1242553843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 190204` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

6 packages built:

- hydrus
- jellyfin-mpv-shim
- plex-mpv-shim
- python310Packages.mpv
- python39Packages.mpv
- sublime-music

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

hydrus:

got build log for '/nix/store/1gx5c1qvq522m1zrxys0ja0pfiwhcxdb-python3.10-hydrus-499' from 'daemon'
When evaluating attribute ‘hydrus’:
warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.10-nose-1.3.7

Near pkgs/applications/graphics/hydrus/default.nix:55:3:
```
   |
55 |   checkInputs = with python3Packages; [ nose mock httmock ];
   |   ^
```
Near pkgs/applications/graphics/hydrus/default.nix:28:3:
```
   |
28 |   propagatedBuildInputs = with python3Packages; [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python310Packages.mpv:

got build log for '/nix/store/9lc9fn5kbf2dyznixbdkjmiph1k37f5z-python3.10-mpv-1.0.1' from 'daemon'
When evaluating attribute ‘python310Packages.mpv’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/mpv/default.nix:28:3:
```
   |
28 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.mpv:

got build log for '/nix/store/34bvpg4pdn97xs7zhxg41q0g591xr027-python3.9-mpv-1.0.1' from 'daemon'
When evaluating attribute ‘python39Packages.mpv’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/mpv/default.nix:28:3:
```
   |
28 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
