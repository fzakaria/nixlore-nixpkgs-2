From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gnome: Try to reduce output closure
Date: Wed, 13 Oct 2021 17:35:45 +0000
Message-ID: <141533.c942557113@nixpkgs.nixlore.dev>
In-Reply-To: <141533@nixpkgs.nixlore.dev>
References: <141533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141533#issuecomment-942557113
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 141533` at 050a1d0a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gnome.gnome-documents <https://gist.github.com/5cf2663257b22be59b1dc2fbf735a6c2>

  1 package skipped due to time constraints:

- gnome.gnome-boxes

  33 packages built successfully:

- adwaita-qt
- denemo
- dleyna-connector-dbus
- dleyna-core
- dleyna-renderer
- dleyna-server
- empathy (gnome.empathy)
- evince (gnome.evince)
- glom
- gnome-photos (gnome.gnome-photos)
- gnome.cheese
- gnome.file-roller
- gnome.gnome-books
- gnome.gnome-contacts
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-music
- gnome.gnome-online-miners
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-user-share
- grilo-plugins (gnome.grilo-plugins)
- libgxps (gnome.libgxps)
- gnome.nautilus
- gnome.nautilus-python
- gnome.sushi
- gnome.totem
- tracker-miners (gnome.tracker-miners)
- kgx
- mate.atril
- pantheon.extra-elementary-contracts
- phosh
- python38Packages.dogtail
- python39Packages.dogtail
- qgnomeplatform

  3 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/dogtail/default.nix:57:0:
```
   |
57 |     description = "GUI test tool and automation framework that uses Accessibility technologies to communicate with desktop applications";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/dleyna-core/default.nix:25:5:
```
   |
25 |     ./0001-Search-connectors-in-DLEYNA_CONNECTOR_PATH.patch
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/dleyna-core/default.nix:49:5:
```
   |
49 |     license = licenses.lgpl21;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 141533` at 050a1d0a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gnome.gnome-documents <https://gist.github.com/450152c23214c34ae909f4e8cb5c79af>

  1 package skipped due to time constraints:

- dropbox-cli

  34 packages built successfully:

- adwaita-qt
- denemo
- dleyna-connector-dbus
- dleyna-core
- dleyna-renderer
- dleyna-server
- empathy (gnome.empathy)
- evince (gnome.evince)
- glom
- gnome-photos (gnome.gnome-photos)
- gnome.cheese
- gnome.file-roller
- gnome.gnome-books
- gnome.gnome-boxes
- gnome.gnome-contacts
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-music
- gnome.gnome-online-miners
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-user-share
- grilo-plugins (gnome.grilo-plugins)
- libgxps (gnome.libgxps)
- gnome.nautilus
- gnome.nautilus-python
- gnome.sushi
- gnome.totem
- tracker-miners (gnome.tracker-miners)
- kgx
- mate.atril
- pantheon.extra-elementary-contracts
- phosh
- python38Packages.dogtail
- python39Packages.dogtail
- qgnomeplatform

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/dleyna-core/default.nix:25:5:
```
   |
25 |     ./0001-Search-connectors-in-DLEYNA_CONNECTOR_PATH.patch
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/dleyna-core/default.nix:49:5:
```
   |
49 |     license = licenses.lgpl21;
   |     ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/dogtail/default.nix:57:0:
```
   |
57 |     description = "GUI test tool and automation framework that uses Accessibility technologies to communicate with desktop applications";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
