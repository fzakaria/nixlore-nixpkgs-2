From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multipath-tools: fix the service path to multipathd
Date: Thu, 11 Mar 2021 22:38:19 +0000
Message-ID: <115960.c797096869@nixpkgs.nixlore.dev>
In-Reply-To: <115960@nixpkgs.nixlore.dev>
References: <115960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115960#issuecomment-797096869
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115960` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build and already failed to build on hydra master:

- libvmi: log was empty
- qemu_xen: log was empty
- qemu_xen-light: log was empty
- qubes-core-vchan-xen: log was empty
- xen: log was empty
- xen-light: log was empty
- xen-slim: log was empty

  11 packages failed to build and are new build failures:

- (qemu_xen_4_10): log was empty
- (qemu_xen_4_10-light): log was empty
- (xenPackages.xen-vanilla: log was empty
- ,xenPackages.xen_4_10-vanilla: log was empty
- ,xen_4_10): log was empty
- (xenPackages.xen-light: log was empty
- ,xenPackages.xen_4_10-light: log was empty
- ,xen_4_10-light): log was empty
- (xenPackages.xen-slim: log was empty
- ,xenPackages.xen_4_10-slim: log was empty
- ,xen_4_10-slim): log was empty

1 package built:

- multipath-tools

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

libvmi:

warning: attribute-typo
A likely typo in `libVersion` argument was found, did you mean `version`?

Near pkgs/development/libraries/libvmi/default.nix:18:3:
```
   |
18 |   libVersion = "0.0.12";
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libvmi/default.nix:47:5:
```
   |
47 |     license = with licenses; [ gpl3 lgpl3 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libvmi/default.nix:47:5:
```
   |
47 |     license = with licenses; [ gpl3 lgpl3 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

multipath-tools:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/multipath-tools/default.nix:50:5:
```
   |
50 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/multipath-tools/default.nix:47:3:
```
   |
47 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
