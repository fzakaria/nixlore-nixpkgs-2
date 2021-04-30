From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilypond: 2.22.0 -> 2.22.1
Date: Fri, 30 Apr 2021 20:31:55 +0000
Message-ID: <121313.c830364576@nixpkgs.nixlore.dev>
In-Reply-To: <121313@nixpkgs.nixlore.dev>
References: <121313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121313#issuecomment-830364576
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121313` at 002065e2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- spring
- springLobby

  23 packages built successfully:

- adapta-gtk-theme
- asciidoc-full
- asciidoc-full-with-plugins
- btrbk
- ccache
- ccacheStdenv
- chrome-gnome-shell
- denemo
- disorderfs
- frescobaldi
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- rep (kakounePlugins.rep)
- lilypond
- lilypond-with-fonts
- pantheon.elementary-session-settings
- solfege
- udiskie

--------

Result of `nixpkgs-review pr 121313` at 002065e2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- spring
- springLobby

  28 packages built successfully:

- adapta-gtk-theme
- asciidoc-full
- asciidoc-full-with-plugins
- btrbk
- ccache
- ccacheStdenv
- ccacheWrapper
- chrome-gnome-shell
- clevis
- denemo
- disorderfs
- frescobaldi
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- rep (kakounePlugins.rep)
- lilypond
- lilypond-with-fonts
- luksmeta
- pantheon.elementary-session-settings
- solfege
- tang
- udiskie

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

help2man is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/misc/lilypond/default.nix:43:3:
```
   |
43 |   buildInputs =
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

zip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/misc/lilypond/default.nix:43:3:
```
   |
43 |   buildInputs =
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/misc/lilypond/default.nix:56:5:
```
   |
56 |     license = licenses.gpl3;
   |     ^
```
