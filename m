From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnupg: add pinentry to systemPackages
Date: Wed, 01 Jul 2020 15:28:22 +0000
Message-ID: <90214.c652487240@nixpkgs.nixlore.dev>
In-Reply-To: <90214@nixpkgs.nixlore.dev>
References: <90214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90214#issuecomment-652487240
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I did do some digging, and it seems gnupg defaults to `${gnupg}/bin/pinentry`, if we don't explicitly pass it another pinentry program during configure. it doesn't try to discover from `$PATH`, at least not without more patching (but I'm also not sure anymore if it's a good idea to discover from `$PATH`, or a potential security hole). So I'm not sure this PR here will solve anything. I assume people who don't want to use the pinentry flavour selected by the module system should set it to null, and point to their pinentry of choice inside `gpg-agent.conf` (like in #73332).

On the topic of falling back to ncurses if you're connecting via ssh (as https://github.com/NixOS/nixpkgs/issues/73332#issuecomment-592255299 seems to suggest):

I see there's some ncurses fallback code on some graphical pinentries.

However, this seems to not be working in all cases (for example `services.screen-locker` uses xss-lock with `i3lock`, which only seems to set `SetIdleHint` from `logind`, but the `gnome3` pinentry checks for the gnome-screensaver status over its specific DBUS endpoint).

I assume adding more generic support for these things into the graphical pinentries should be a good thing, and could improve the situation a lot.

There's also `PINENTRY_USER_DATA`, but this seems to be more of a loophole for people to [write their own wrappers](https://gist.github.com/kevinoid/189a0168ef4ceae76ed669cd696eaa37) than a standardized solution, so not sure if we should do anything there.
