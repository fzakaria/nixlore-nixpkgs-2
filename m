From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librime: add support for plugins
Date: Sun, 19 Dec 2021 07:45:54 +0000
Message-ID: <151155.c997344858@nixpkgs.nixlore.dev>
In-Reply-To: <151155@nixpkgs.nixlore.dev>
References: <151155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151155#issuecomment-997344858
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


The reasons why I make this pr instead of adding a parameter of plugins
are following:

1. Usage. Librime is not the terminal for users. If wanting to add a
plugin, we must override the terminal such as fcitx5-rime and ibus-rime
or make an overlay for it.
2. Binary cache. Unlike dwm, librime is not the terminal. Any
changes of plugins will cause the rebuild of librime and its referrers
making the binary cache useless.

Of course, the build time is short. So adding a parameter is accepted. I
will open a new pr for this.


> Also please feel free to remove me and add yourself as maintainer if you would like. Thanks!

This pr may not be merged. I will do this in the future.


Ming-Chuan ***@***.***> writes:

> @sifmelcara commented on this pull request.
>
> IMHO it would be better to just let librime accepts a list of plugin for it to build together with, which should make things simpler
>
>  which will cause mass rebuilding for referrers if new plugins are added
>
> Only fcitx5-rime/ibus-rime and brise depends on it so it is probably acceptable?
>
> However, nowadays I use chewing and basically don't use rime anymore, so it would be better to find some rime user to do the review.
>
> Also please feel free to remove me and add yourself as maintainer if you would like. Thanks!
>
> —
> Reply to this email directly, view it on GitHub, or unsubscribe.
> Triage notifications on the go with GitHub Mobile for iOS or Android. 
> You are receiving this because you authored the thread.
