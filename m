From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtksourceview4: fix intermittent "resource not found" build errors
Date: Sat, 20 Mar 2021 19:22:34 +0000
Message-ID: <117047.c803450189@nixpkgs.nixlore.dev>
In-Reply-To: <117047@nixpkgs.nixlore.dev>
References: <117047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117047#issuecomment-803450189
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117047` at 380220c3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- gtkd
- tilix

  17 packages built successfully:

- gnome-builder <https://gist.github.com/012f3d172eb3ca52ed9f2cff33957d15>
- gnome-latex <https://gist.github.com/ba877f6f6d864384184551e5e8abb58d>
- gnome3.gedit <https://gist.github.com/dd9eb1aa549918ff6037af527e16b41b>
- gnome3.gnome-boxes <https://gist.github.com/2a4cedb9eb8be69f19e9caa2ce01780c>
- gnome3.gnome-calculator <https://gist.github.com/95b08089a62a1b7af02e78732091107b>
- gtksourceview4 <https://gist.github.com/b168b6b603f394b3b21ceeb8ece05dc2> (gnome3.gtksourceview4)
- meld <https://gist.github.com/77abade3ce091eb55bb6402ecf15abb1> (gnome3.meld)
- gnome3.sushi <https://gist.github.com/ab002720a66ed28a96d9071a5e286ed8>
- gtksourceviewmm4 <https://gist.github.com/1018dcc6f04a4e91391a3fd783768d97>
- gtranslator <https://gist.github.com/785d9a17c3417d1ab58849539fb53a04>
- gupnp-tools <https://gist.github.com/92f1cc3863b2ae6e22e0749339af2bc4>
- rabbitvcs <https://gist.github.com/da039d378878ba5a4fbc2b2b051eeb81>
- setzer <https://gist.github.com/ac2b6b818d3206fb651a27559dc7e9e9>
- tepl <https://gist.github.com/c9d04a3d884488437fca776a0bd671f8>
- vala-language-server <https://gist.github.com/4502c2fe873a29c00771d70fdc022d62>
- virt-manager <https://gist.github.com/fb7e3272937c51146ea1e9e40152411b>
- xed-editor <https://gist.github.com/c360f86ee3b80643eee4e395c006a09d>

  4 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/gtksourceview/4.x.nix:30:5:
```
   |
30 |     ./4.x-nix_share_path.patch
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/libraries/gtksourceview/4.x.nix:43:3:
```
   |
43 |   checkPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/gtksourceview/4.x.nix:60:5:
```
   |
60 |     license = licenses.lgpl21;
   |     ^
```
- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/gtksourceview/4.x.nix:40:3:
```
   |
40 |   enableParallelBuilding = true;
   |   ^
```
--------

Result of `nixpkgs-review pr 117047` at 380220c3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- fractal

  19 packages built successfully:

- gnome-builder <https://gist.github.com/4b04bf83c45ff7d7cb9fd04ef7d8843d>
- gnome-latex <https://gist.github.com/5ff109aeb43f6d50f24213cf315c8dd1>
- gnome3.gedit <https://gist.github.com/31d94761086972180e9ebaa9a745a641>
- gnome3.gnome-boxes <https://gist.github.com/6794bbeff80728fc383f8a4a3e8fb9a9>
- gnome3.gnome-calculator <https://gist.github.com/1859209de1d99deffbb6cdc044ed4c2a>
- gtksourceview4 <https://gist.github.com/61fa5c2f50fcdb81378a40e989f120e2> (gnome3.gtksourceview4)
- meld <https://gist.github.com/5e445cbb79c12e5d49a25e15faa34fdb> (gnome3.meld)
- gnome3.sushi <https://gist.github.com/a322ee9ab1609aa85cd4c664a17a2613>
- gtkd <https://gist.github.com/f967c45f37c7c52a4e3230e195f8ea28>
- gtksourceviewmm4 <https://gist.github.com/c0372877bcf7f764a47d7ff85b41dcbe>
- gtranslator <https://gist.github.com/dd8648ea95ffac5e2cc8ed89f5ecb2aa>
- gupnp-tools <https://gist.github.com/cb41310f58afb33b16d76d1bb31346eb>
- rabbitvcs <https://gist.github.com/87662ec5da7876909d8f062e2ebeddd1>
- setzer <https://gist.github.com/163e4f1d316d1a5d6bbb66235aec177a>
- tepl <https://gist.github.com/f678af02af05a687980fd41a4c658c87>
- tilix <https://gist.github.com/9ce02ed257c1f249eee68b5e105fa0c2>
- vala-language-server <https://gist.github.com/ad8c495ecd85e14fb2a0d2d0c63d8b43>
- virt-manager <https://gist.github.com/ea3ebc8d192ef3b192c4149a77da14e2>
- xed-editor <https://gist.github.com/ff21e7c40a86e57d937705b5d401040d>

  4 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/gtksourceview/4.x.nix:30:5:
```
   |
30 |     ./4.x-nix_share_path.patch
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/libraries/gtksourceview/4.x.nix:43:3:
```
   |
43 |   checkPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/gtksourceview/4.x.nix:60:5:
```
   |
60 |     license = licenses.lgpl21;
   |     ^
```
- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/gtksourceview/4.x.nix:40:3:
```
   |
40 |   enableParallelBuilding = true;
   |   ^
```
