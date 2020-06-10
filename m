From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: deterministic .desktop file
Date: Wed, 10 Jun 2020 21:54:31 +0000
Message-ID: <89179.c642287749@nixpkgs.nixlore.dev>
In-Reply-To: <89179@nixpkgs.nixlore.dev>
References: <89179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89179#issuecomment-642287749
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know much about Sway but it seems to me that if a user chooses to set up Sway in Home Manager then they don't really want a `sway.desktop` but a `home-manager.desktop`. The HM desktop file could do something like starting a `hm-graphical-session.target` systemd unit, which in turn would pull in a `sway.service` and other graphical services the user would like.

This is sort of how the HM `xsession` module works but kicking off `hm-graphical-session.target` from `~/.xsession` instead of a desktop file.

Edit: It might be worth mentioning that to do this property one would need to use the system `--wait` option, which does not work by default in NixOS due to its troublesome user session dbus setup. But I imagine that it would be possible to work-around by having a occasionally-check-if-sway-is-still-running-and-break-if-not loop.
