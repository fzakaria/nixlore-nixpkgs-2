From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot see the documentation in Evince
Date: Sun, 19 Sep 2021 22:01:55 +0000
Message-ID: <137269.c922543640@nixpkgs.nixlore.dev>
In-Reply-To: <137269@nixpkgs.nixlore.dev>
References: <137269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137269#issuecomment-922543640
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if I open yelp by itself it works

Do you mean that the help page gets opened in Yelp if you start yelp beforehand, even when installed by `nix-env`? That does not make any sense to me. Unless Yelp reacts to opening the help by crashing if not pre-opened.

The difference between `systemPackages` vs `nix-env` is likely caused by `~/.nix-profile/share` not being in `XDG_DATA_DIRS`, or `yelp.desktop` not being linked to `~/.nix-profile/share/applications`.

You can check if the URI protocol is registered. For GNOME, you can use `gio mime x-scheme-handler/help` command from `glib` package, and I would expect Plasma has something similar.
