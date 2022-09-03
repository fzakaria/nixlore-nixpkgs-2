From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Switch to lucid as the default toolkit
Date: Sat, 03 Sep 2022 10:37:06 +0000
Message-ID: <189543.c1236092791@nixpkgs.nixlore.dev>
In-Reply-To: <189543@nixpkgs.nixlore.dev>
References: <189543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189543#issuecomment-1236092791
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As already said, this is a regression for anyone that is starting Emacs for the first time since it affect the menus. I think it is still important for new Emacs users to have the best experience they can get as possible (even if Emacs is not nice to look/use anyway for a first time user)

Given the choices "looks worse but much better stability" and "looks better but crashes" I think the choice should clearly be the former.
It might be a visual regression (it's not in my setup, YMMV) but overall stability should be the top priority.

> I used the GTK port for a long time and none of the issues that affects it ever affect me. I know some people that few things like Emacs daemon is really important, but generally those people are already advanced Emacs users and once they get there they can switch toolkits themselves

As the most active maintainer of Emacs in nixpkgs I know this to be untrue from the bug reports I receive both here and on chat (sometimes in private messages).
There are lots of people using the daemon mode that are not advanced users who suffer from these instabilities.

The daemon mode is a core feature of Emacs, GTK is not (and I'd like to point out that I don't use this myself so I'm not arguing in my own self interest here).

> I eventually expect that we switch to the PGTK port as default because even on X11 I find that it works much better than the old GTK2/3 port. Yeah, this may not happen once Emacs 29 is released since it seems that the port is really bug right now, but I expect most of the bugs to be ironed out once a stable release is made and this port has more attention from users (or maybe not, someone can dream)

I on the other hand do not expect to switch defaults to the pgtk build any time soon, certainly not within the next couple of years and given how reluctant the GTK upstream is to fix X11 related bugs.
It's better to rip this band-aid off earlier and deal with the fact that GTK is serving the wishes of Gnome and not other downstream software.

> BTW, reading the issue it seems that this is being considered on GTK5, and PGTK is a strict GTK3 port no?

Yes, this is something I wanted to point out as a potential future issue that we can entirely avoid by not relying on GTK where it's not necessary.
