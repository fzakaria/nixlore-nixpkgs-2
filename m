From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix grab-site and python3Packages.lmdb
Date: Mon, 26 Apr 2021 22:17:19 +0000
Message-ID: <120785.c827179335@nixpkgs.nixlore.dev>
In-Reply-To: <120785@nixpkgs.nixlore.dev>
References: <120785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120785#issuecomment-827179335
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120785` at 68756398 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  61 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- libsForQt512.baloo
- libsForQt512.baloo-widgets
- libsForQt512.discover
- libsForQt512.dolphin
- libsForQt512.dolphin-plugins
- libsForQt512.dragon
- libsForQt512.elisa
- libsForQt512.gwenview
- ...

  1 package failed to build:

- pantheon.appcenter <https://gist.github.com/5812deb25182870b4b733b4798f5d993>

  48 packages skipped due to time constraints:

- caffe
- denemo
- dero
- gerbil
- gerbil-unstable
- glom
- kdev-php
- kdev-python
- kdevelop-unwrapped
- libmodsecurity
- ...

  44 packages built successfully:

- appstream
- bookworm
- evince (gnome3.evince)
- gawkextlib.lmdb
- gnome-feeds
- gnome3.sushi
- grab-site
- haskellPackages.lmdb
- haskellPackages.lmdb-high-level
- haskellPackages.lmdb-simple
- knot-dns
- knot-resolver
- libsForQt5.appstream-qt (libsForQt515.appstream-qt ,plasma5Packages.appstream-qt)
- libsForQt5.baloo (libsForQt515.baloo ,plasma5Packages.baloo)
- libsForQt5.baloo-widgets (libsForQt515.baloo-widgets ,plasma5Packages.baloo-widgets)
- libsForQt5.dragon (libsForQt515.dragon ,plasma5Packages.dragon)
- libsForQt5.kde-cli-tools (libsForQt515.kde-cli-tools ,plasma5Packages.kde-cli-tools)
- libsForQt5.khotkeys (libsForQt515.khotkeys ,plasma5Packages.khotkeys)
- libsForQt5.kmenuedit (libsForQt515.kmenuedit ,plasma5Packages.kmenuedit)
- libsForQt5.krohnkite (libsForQt515.krohnkite ,plasma5Packages.krohnkite)
- libsForQt5.kwin-dynamic-workspaces (libsForQt515.kwin-dynamic-workspaces ,plasma5Packages.kwin-dynamic-workspaces)
- libsForQt5.kwin-tiling (libsForQt515.kwin-tiling ,plasma5Packages.kwin-tiling)
- libsForQt5.parachute (libsForQt515.parachute ,plasma5Packages.parachute)
- libsForQt5.plasma-browser-integration (libsForQt515.plasma-browser-integration ,plasma5Packages.plasma-browser-integration)
- libsForQt5.plasma-disks (libsForQt515.plasma-disks ,plasma5Packages.plasma-disks)
- libsForQt5.plasma-workspace (libsForQt515.plasma-workspace ,plasma5Packages.plasma-workspace)
- libsForQt5.systemsettings (libsForQt515.systemsettings ,plasma5Packages.systemsettings)
- libsForQt514.appstream-qt
- libsForQt514.baloo
- libsForQt514.baloo-widgets
- lmdb
- metadata-cleaner
- meteo
- pantheon.elementary-calculator
- pantheon.elementary-camera
- pantheon.elementary-code
- pantheon.elementary-greeter
- pantheon.elementary-terminal
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- python38Packages.lmdb
- python39Packages.lmdb
- setzer
- snippetpixie

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/libraries/lmdb/default.nix:28:3:
```
   |
28 |   checkPhase = "make test";
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/lmdb/default.nix:15:15:
```
   |
15 |   patches = [ ./hardcoded-compiler.patch ];
   |               ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
