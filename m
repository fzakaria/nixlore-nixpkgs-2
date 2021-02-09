From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsettingsd: 1.0.0 -> 1.0.2
Date: Tue, 09 Feb 2021 19:51:16 +0000
Message-ID: <112561.c776198557@nixpkgs.nixlore.dev>
In-Reply-To: <112561@nixpkgs.nixlore.dev>
References: <112561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112561#issuecomment-776198557
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112561` at 3e37e89e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.kde-gtk-config
- libsForQt514.kde-gtk-config

  2 packages built:

- libsForQt5.kde-gtk-config <https://gist.github.com/25013a8b32f0fb86be94ba22fe0c4b57> (libsForQt515.kde-gtk-config ,plasma5Packages.kde-gtk-config)
- xsettingsd <https://gist.github.com/0800fb3f137b58284b2fa4b8f7375b80>

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/X11/xsettingsd/default.nix:15:5:
```
   |
15 |     ./SConstruct.patch
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/tools/X11/xsettingsd/default.nix:22:3:
```
   |
22 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/X11/xsettingsd/default.nix:26:3:
```
   |
26 |   installPhase = ''
   |   ^
```
