From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] treewide (darwin): fix or enable darwin build for many packages (5)
Date: Sat, 13 Mar 2021 01:33:42 +0000
Message-ID: <115974.c797843251@nixpkgs.nixlore.dev>
In-Reply-To: <115974@nixpkgs.nixlore.dev>
References: <115974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115974#issuecomment-797843251
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115974` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

15 packages built:

- ardour_5
- htmlcxx
- kissfft
- levmar
- lgogdownloader
- libcli
- libnatpmp
- meshlab
- netsniff-ng
- qm-dsp
- shhmsg
- shhopt
- snake4
- swift-im
- torrential

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

ardour_5:

warning: attribute-typo
A likely typo in `wafConfigureFlags` argument was found, did you mean `configureFlags`?

Near pkgs/applications/audio/ardour/5.nix:115:3:
```
    |
115 |   wafConfigureFlags = [
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/ardour/5.nix:158:5:
```
    |
158 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unused-argument
Unused argument: `glibc`.
Near pkgs/applications/audio/ardour/5.nix:11:3:
```
   |
11 | , glibc
   |   ^
```
