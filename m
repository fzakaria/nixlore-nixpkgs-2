From: "loafofpiecrust" <loafofpiecrust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create a graphical configuration module which is enabled when wayland and or xserver is enabled
Date: Wed, 17 Nov 2021 00:48:52 +0000
Message-ID: <139984.c970968200@nixpkgs.nixlore.dev>
In-Reply-To: <139984@nixpkgs.nixlore.dev>
References: <139984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139984#issuecomment-970968200
X-GitHub-Login: loafofpiecrust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fantastic @Artturin!
@jtojnar We could use top-level `services`, but I personally think it's very helpful to logically group these related services together into `session.graphical` or similar. I understand `session` evoking "after logging in" but the desktop manager is what controls the session and the display manager is also what _starts_ sessions, so it's directly related.
I like having the distinction between `services` and `session` because sessions like Gnome tend to produce `sessions/*.desktop` files, act differently than other services, and are often mutually exclusive at runtime (I can't run both Gnome and KDE at once).

I think that my proposed grouping lends itself well to KDE and Gnome which have both wayland and X variants. I might prefer something more generic than `desktopManager` and `windowManager` etc (unless those distinctions are useful to others), instead something that encompasses that this is just the top-level program for a user session. Maybe `sessions`.

Examples: `session.graphical.sessions.plasma5`, `session.graphical.sessions.gnome`, along with wayland-only sway at `session.graphical.sessions.sway` or x11-only i3 at `session.graphical.sessions.i3`. ~I could live with `services.graphical.*` as well, but I don't know of any services grouped that way. My understanding is that `services` should be flat and if we need hierarchy beyond individual services then we resort to a different  config attribute.~ (Edit: misread the `services.graphical` bit, we could use `session.graphical.enable` too)

Along with that, we could continue to have `services.xserver` with a reduced definition, and if you write something like `session.graphical.sessions.i3.enable = true;` then that causes `services.xserver.enable = true;`.  @Artturin The thing with `services.wayland` is that wayland isn't a service at all, while xserver is. So it would be confusing to me to put that under `services`.
