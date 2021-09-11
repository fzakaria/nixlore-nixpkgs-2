From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.05] evolution, evolution-ews, evolution-data-server: backport patch release bumps
Date: Sat, 11 Sep 2021 00:09:49 +0000
Message-ID: <137311.c917298855@nixpkgs.nixlore.dev>
In-Reply-To: <137311@nixpkgs.nixlore.dev>
References: <137311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137311#issuecomment-917298855
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137311` at cfe6bd05 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- gnome.gnome-documents <https://gist.github.com/24e17cca2245a0d067b5c6c603be4ee9>
- gnome.gnome-todo <https://gist.github.com/a73e147f180ec61f3bd28d20909edd5d>
- xmonad_log_applet <https://gist.github.com/7e62f48afc2adb5f516af8a05e2d0ea7>

  1 package skipped due to time constraints:

- adapta-gtk-theme

  41 packages built successfully:

- almanah
- bubblemail
- calls
- chrome-gnome-shell
- empathy (gnome.empathy)
- evolution
- evolution-data-server (gnome.evolution-data-server ,gnome.evolution_data_server)
- evolution-ews
- folks (gnome.folks)
- gnome-photos (gnome.gnome-photos)
- gnome.bijiben (gnome.gnome-notes)
- gnome.file-roller
- gnome.geary
- gnome.gnome-applets
- gnome.gnome-books
- gnome.gnome-boxes
- gnome.gnome-calendar
- gnome.gnome-contacts
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-flashback
- gnome.gnome-maps
- gnome.gnome-panel
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.gnome-user-share
- gnome.nautilus
- gnome.nautilus-python
- gnome.pomodoro
- tracker-miners (gnome.tracker-miners)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- kgx
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-session-settings
- pantheon.extra-elementary-contracts
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- phosh

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137311` at cfe6bd05 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- gnome.gnome-documents <https://gist.github.com/7efeb1383ee5960df562e7d8dd1185ed>
- gnome.gnome-todo <https://gist.github.com/0f4ab3198484ea05f7f3750a5e5c91b2>
- xmonad_log_applet <https://gist.github.com/502017fefc3e5d4e9385444cfecff1cc>

  2 packages skipped due to time constraints:

- adapta-gtk-theme
- dropbox-cli

  44 packages built successfully:

- almanah
- bubblemail
- calls
- chrome-gnome-shell
- elementary-planner
- empathy (gnome.empathy)
- evolution
- evolution-data-server (gnome.evolution-data-server ,gnome.evolution_data_server)
- evolution-ews
- evolutionWithPlugins
- folks (gnome.folks)
- gnome-photos (gnome.gnome-photos)
- gnome.bijiben (gnome.gnome-notes)
- gnome.file-roller
- gnome.geary
- gnome.gnome-applets
- gnome.gnome-books
- gnome.gnome-boxes
- gnome.gnome-calendar
- gnome.gnome-contacts
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-flashback
- gnome.gnome-maps
- gnome.gnome-panel
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.gnome-user-share
- gnome.nautilus
- gnome.nautilus-python
- gnome.pomodoro
- tracker-miners (gnome.tracker-miners)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- kgx
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-session-settings
- pantheon.extra-elementary-contracts
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- phosh

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/desktops/gnome/core/evolution-data-server/default.nix:19:5:
```
   |
19 |     (substituteAll {
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome/core/evolution-data-server/default.nix:62:5:
```
   |
62 |     license = licenses.lgpl2;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
