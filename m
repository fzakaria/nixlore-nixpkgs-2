From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `waydroid first-launch` fails to launch
Date: Mon, 23 Jan 2023 04:00:08 +0000
Message-ID: <211741.c1399766881@nixpkgs.nixlore.dev>
In-Reply-To: <211741@nixpkgs.nixlore.dev>
References: <211741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211741#issuecomment-1399766881
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce on Plasma Mobile.

I expect that environmental pollution from a GNOME or Phosh system made the required bindings available to previous users and testers.

* * *

Side-note: tip for future search users who want to find packages providing the gobject introspection bindings, use `nix-locate` this way:

```
 $ nix-locate --top-level --regex '/Gtk-.*\.gir' | grep gir
gtk4.dev                                      7,458,518 r /nix/store/q7rwmj163mk4dkar5wcbkdmha71518jq-gtk4-4.8.2-dev/share/gir-1.0/Gtk-4.0.gir
gtk3.dev                                      9,769,893 r /nix/store/8qrnvlkh53ysq0h31wpx5sc86jyfyjjp-gtk+3-3.24.34-dev/share/gir-1.0/Gtk-3.0.gir
gtk2-x11.dev                                  7,184,695 r /nix/store/wda8m9nzvakxywv9jlki3iad7p2y5sda-gtk+-2.24.33-dev/share/gir-1.0/Gtk-2.0.gir
factor-lang.out                               3,754,948 r /nix/store/fx13pm7bficrrvykrh43hnx9dag24q37-factor-lang-0.98/lib/factor/basis/gtk/Gtk-3.0.gir
```

The `/` at the beginning forces the match to start a filename, the `-` after the package name forces it to be a bit more complete (no match for e.g. `GtkSource`), and the `\.gir` at the end ensures we get relevant results.
