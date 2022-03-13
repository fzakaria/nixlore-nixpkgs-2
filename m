From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gdk-pixbuf: multiple module files
Date: Sun, 13 Mar 2022 17:46:19 +0000
Message-ID: <153275.c1066149626@nixpkgs.nixlore.dev>
In-Reply-To: <153275@nixpkgs.nixlore.dev>
References: <153275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153275#issuecomment-1066149626
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply, this got lost in my queue. I think this is reasonable compromise between performance and convenience for packaging.

Primary concerns would be that gdk-pixbuf does not normally allow this so I am not sure how well does [`gdk_pixbuf_io_init_modules` function](https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/blob/ab562505fb12887dd7a1a4e6a467087e76e036ca/gdk-pixbuf/gdk-pixbuf-io.c#L378) handle being called multiple times, potentially with overlapping cache files.

Some basic tests along the line of https://github.com/NixOS/nixpkgs/blob/b77494badb8995a024b72afccc597fffac6bc041/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix#L40 would go a long way in making sure this does not bring any unfortunate breakage, without having to rebuild the world.
