From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: "Something has gone wrong." (cannot login)
Date: Sun, 11 Oct 2020 10:11:19 +0000
Message-ID: <100030.c706681308@nixpkgs.nixlore.dev>
In-Reply-To: <100030@nixpkgs.nixlore.dev>
References: <100030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100030#issuecomment-706681308
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dump from wingpanel-applications-menu is tracked at https://github.com/NixOS/nixpkgs/issues/100209. I noticed that today. However, I believe they've refactored wingpanel that the plugin dies in its own process but wingpanel continues on with a degraded state. So the session `oh no`'ing is probably not related to that one. As for the coredump, I should've linked the gnome docs on making them useful: https://wiki.gnome.org/Community/GettingInTouch/Bugzilla/GettingTraces/Details. I can get back to you with configuration.nix for debug symbols.

And tbh in the nixpkgs gnome docs we should commit how to get this info on nixos. 
Though one does acquire a skill over time to read a stacktrace without debug symbols etc, I can see that it happens at `Meta.run` https://github.com/elementary/gala/blob/7a76ae3028f897d835fbf4bb5a639ba021975a97/src/Main.vala#L59, which maybe confirms what I said in https://github.com/NixOS/nixpkgs/issues/100030#issuecomment-706419997 that it could be a mutter issue. 

While we try to get a helpful backtrack, it could be useful to try https://github.com/NixOS/nixpkgs/pull/100116 because there's a bump to mutter 3.34 there. It's possible one of the commits could fix it for you.
