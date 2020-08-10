From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.xserver` naming is confusing
Date: Mon, 10 Aug 2020 19:49:59 +0000
Message-ID: <94799.c671553787@nixpkgs.nixlore.dev>
In-Reply-To: <94799@nixpkgs.nixlore.dev>
References: <94799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94799#issuecomment-671553787
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not really sure if there's a suggestion to a solution here?

I'm not suggesting a solution, because I don't think I know enough about the whole situation. One possibility would be to move `desktopManager` and `displayManager` out of `xserver`, maybe into a new attribute (`graphical`? `desktop`?).

While 99% of the desktop and window managers still need X, this will obviously shift in the future. I expect existing environments to slowly transition to Wayland and new ones to be built exclusively for Wayland. Thus, collecting them under the `xserver` attribute (or any single protocol-specific name) will sooner or later lead to confusion.

> Is it that you believed gnome to be a wayland only environment, and were confused that you had to enable xserver?

Yes, exactly. I know GDM still uses X but it feels weird nevertheless. And the current documentation about this attribute re-enforces this.

I've now enabled `xserver` so I'd expect to be able to use all of the other `xserver.*` options, but most of them should have no effect on a Wayland session.

Another confusion point is that enabling xserver is *required* for any of the desktop environments to work. From a Nix/module perspective, this is fine and makes perfectly sense. But from an intuition stand point, I'd think enabling Gnome should enable all used components.
