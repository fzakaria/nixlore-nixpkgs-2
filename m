From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtksourceview4: 4.8.0 -> 4.8.1
Date: Wed, 03 Mar 2021 13:45:50 +0000
Message-ID: <114981.c789724568@nixpkgs.nixlore.dev>
In-Reply-To: <114981@nixpkgs.nixlore.dev>
References: <114981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114981#issuecomment-789724568
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114981` at 2c1aaa27 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- gtkd
- tilix

  18 packages failed to build:

- fractal <https://gist.github.com/8e27425c07b41e93d0d4ff2f08fda6a2>
- gnome-builder <https://gist.github.com/f7ac4b4afd094465d82eca496bae8f03>
- gnome-latex <https://gist.github.com/1a369dac7b9e085115a11779162091e6>
- gnome3.gedit <https://gist.github.com/82d4e24565ecd96d41241bbd2b18429f>
- gnome3.gnome-boxes <https://gist.github.com/474be9e6361727e1a318e5c0c6a93ed4>
- gnome3.gnome-calculator <https://gist.github.com/415038cd475ef04d68379164a6e76403>
- gtksourceview4 <https://gist.github.com/3fe3a3656d2a163f408fb448d3d4fa7e> (gnome3.gtksourceview4)
- meld <https://gist.github.com/f735277140e314451a2e6594b44bae44> (gnome3.meld)
- gnome3.sushi <https://gist.github.com/4d3785bf9d57ccfa6eee5ba6f99766fd>
- gtksourceviewmm4 <https://gist.github.com/dc6a714a328fb192f9bbcbe89dc923db>
- gtranslator <https://gist.github.com/bbc9f0b2181fb943cfb156fdc26c22d5>
- gupnp-tools <https://gist.github.com/9360a74255c10479b910af0f496ebc4a>
- rabbitvcs <https://gist.github.com/d49717bc439388585f9225cfb7c88c5a>
- setzer <https://gist.github.com/2bcc7dc791d5a999b7de65d900e5cb5a>
- tepl <https://gist.github.com/8ca70dd84b2a191dbdbdadf7ab74d9a4>
- vala-language-server <https://gist.github.com/a3b7a5394114d23aeae795dd90e63ed2>
- virt-manager <https://gist.github.com/e9d80e0cd310d4eabde4d451a7086bb8>
- xed-editor <https://gist.github.com/e7d879c1fd1e73484fb71eb3f4d29d63>

  4 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/gtksourceview/4.x.nix:29:15:
```
   |
29 |   patches = [ ./4.x-nix_share_path.patch ];
   |               ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/libraries/gtksourceview/4.x.nix:34:3:
```
   |
34 |   checkPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/gtksourceview/4.x.nix:51:5:
```
   |
51 |     license = licenses.lgpl21;
   |     ^
```
- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/gtksourceview/4.x.nix:31:3:
```
   |
31 |   enableParallelBuilding = true;
   |   ^
```
