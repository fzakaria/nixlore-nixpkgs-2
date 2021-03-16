From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaUtils: fix fftw ref
Date: Tue, 16 Mar 2021 11:35:55 +0000
Message-ID: <116476.c800183911@nixpkgs.nixlore.dev>
In-Reply-To: <116476@nixpkgs.nixlore.dev>
References: <116476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116476#issuecomment-800183911
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116476` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- mikutter

  2 packages failed to build and already failed to build on hydra master:

- dwm-status: log was empty
- python39Packages.notify-py: log was empty

11 packages built:

- MMA
- alsaUtils
- i3blocks-gaps
- linuxband
- python38Packages.notify-py
- python38Packages.py3status
- python38Packages.toggl-cli
- python39Packages.py3status
- rakarrack
- roon-server
- solfege

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

MMA:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/MMA/default.nix:66:5:
```
   |
66 |     license = lib.licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: patch-phase
`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/audio/MMA/default.nix:15:3:
```
   |
15 |   patchPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md
