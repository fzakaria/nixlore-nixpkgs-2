From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ngx: 1.8.0 -> 1.9.1
Date: Wed, 21 Sep 2022 23:16:27 +0000
Message-ID: <192260.c1254327246@nixpkgs.nixlore.dev>
In-Reply-To: <192260@nixpkgs.nixlore.dev>
References: <192260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192260#issuecomment-1254327246
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 192260` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- paperless
- paperless-ng

15 packages built:

- cups-filters
- img2pdf (python310Packages.img2pdf)
- manga-cli
- ocrmypdf (python310Packages.ocrmypdf)
- paperless-ngx
- pdfarranger
- pdfmixtool
- pdfslicer
- python310Packages.pikepdf
- python39Packages.img2pdf
- python39Packages.ocrmypdf
- python39Packages.pikepdf
- qpdf
- splix
- system-config-printer

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

cups-filters:

got build log for '/nix/store/x5p1a85ybfa99b7m65x36ix31vr78bkl-cups-filters-1.28.15' from 'daemon'
When evaluating attribute ‘cups-filters’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/cups/filters.nix:102:3:
```
    |
102 |   meta = {
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: unclear-gpl
`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/misc/cups/filters.nix:105:5:
```
    |
105 |     license = lib.licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'execve' doesn't match anything in file 'filter/gstoraster.c'
Near pkgs/misc/cups/filters.nix:104:
```
    |
104 |     description = "Backends, filters, and other software that was once part of the core CUPS distribution but is no longer maintained by Apple Inc";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

pdfarranger:

got build log for '/nix/store/qfzyvb70i2rpmyz3pg5ip7qxb94pzpyw-pdfarranger-1.9.0' from 'daemon'
When evaluating attribute ‘pdfarranger’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pikepdf>=1.17.0,<6' doesn't match anything in file 'setup.py'
Near pkgs/applications/misc/pdfarranger/default.nix:67:
```
   |
67 |     description = "Merge or split pdf documents and rotate, crop and rearrange their pages using an interactive and intuitive graphical interface";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.img2pdf:

got build log for '/nix/store/j6ih1y8cbll256j0k2r1ckha1f3ikjm4-python3.9-img2pdf-0.4.4' from 'daemon'
When evaluating attribute ‘python39Packages.img2pdf’:
warning: unclear-gpl
`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/img2pdf/default.nix:71:5:
```
   |
71 |     license = licenses.lgpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

splix:

got build log for '/nix/store/3ghdc1kmakw1yd7mj8lpxpfqn53h9b7d-splix-svn-315' from 'daemon'
When evaluating attribute ‘splix’:
warning: unclear-gpl
`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/misc/cups/drivers/splix/default.nix:50:5:
```
   |
50 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

system-config-printer:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

got build log for '/nix/store/x6gbfw5i705kp2668hl1b5j9n91xa6hx-system-config-printer-1.5.15' from 'daemon'
When evaluating attribute ‘system-config-printer’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/system-config-printer/default.nix:78:3:
```
   |
78 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: unclear-gpl
`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/system-config-printer/default.nix:81:5:
```
   |
81 |     license = lib.licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/tools/misc/system-config-printer/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchpatch, udev, intltool, pkg-config, glib, xmlto, wrapGAppsHook
  |                                 ^
```
