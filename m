From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pillow: disable failing test on python2
Date: Thu, 18 Mar 2021 00:41:17 +0000
Message-ID: <116664.c801532223@nixpkgs.nixlore.dev>
In-Reply-To: <116664@nixpkgs.nixlore.dev>
References: <116664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116664#issuecomment-801532223
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116664` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- mailpile

31 packages built:

- blastem
- curaByDagoma
- cura_stable
- displaycal
- dockbarx
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- grass
- hplipWithPlugin_3_16_11
- hplipWithPlugin_3_18_5
- hplip_3_16_11
- hplip_3_18_5
- impressive
- loxodo
- metamorphose2
- ocropus
- odpdown
- pdfread
- plover.stable
- rainbowstream
- scribus
- scyther
- torchat
- winpdb
- xfce.xfce4-dockbarx-plugin (xfce.xfce4_dockbarx_plugin)

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

blastem:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/misc/emulators/blastem/default.nix:46:5:
```
   |
46 |     license = lib.licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: build-tools-in-build-inputs
pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/misc/emulators/blastem/default.nix:29:3:
```
   |
29 |   buildInputs = [ pkg-config SDL2 glew xcftools python pillow vasm ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
