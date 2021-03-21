From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GNOME 40: gtksourceview4 and yelp-tools fixups
Date: Sun, 21 Mar 2021 20:37:32 +0000
Message-ID: <117138.c803655934@nixpkgs.nixlore.dev>
In-Reply-To: <117138@nixpkgs.nixlore.dev>
References: <117138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117138#issuecomment-803655934
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117138` at 805a947d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- gtkd
- spotifywm
- tilix

  1 package failed to build (new failures):

- gtksourceview4 <https://gist.github.com/0a255dc63b45d94430d65cdd8ac1d4ce> (gnome3.gtksourceview4)

  107 packages skipped due to time constraints:

- adapta-gtk-theme
- ajour
- bluefish
- chrome-gnome-shell
- cinnamon.cinnamon-common
- cinnamon.cinnamon-screensaver
- cinnamon.muffin
- cinnamon.xviewer
- denemo
- empathy (gnome3.empathy)
- ...

  1 package built successfully:

- yelp-tools <https://gist.github.com/0bbc02ef1b06f24bb81ad58ff5125cb8> (gnome3.yelp-tools)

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

Near pkgs/development/libraries/gtksourceview/4.x.nix:52:5:
```
   |
52 |     license = licenses.lgpl21;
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
--------

Result of `nixpkgs-review pr 117138` at 805a947d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- fractal
- gnome3.gnome-books
- gnome3.gnome-documents

  1 package failed to build (new failures):

- gtksourceview4 <https://gist.github.com/e00e73a502cc636f3ab81e14acb0dfb3> (gnome3.gtksourceview4)

  162 packages skipped due to time constraints:

- Sylk
- adapta-gtk-theme
- ajour
- anki-bin
- appimage-run
- apple-music-electron
- bitwig-studio1
- bitwig-studio2
- bluefish
- chrome-gnome-shell
- ...

  1 package built successfully:

- yelp-tools <https://gist.github.com/e72b4dc4ca0071a8e44630d703d62d85> (gnome3.yelp-tools)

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

Near pkgs/development/libraries/gtksourceview/4.x.nix:52:5:
```
   |
52 |     license = licenses.lgpl21;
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
