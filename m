From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/anki-sync-server: init
Date: Sat, 07 Oct 2023 08:40:44 +0000
Message-ID: <257692.rc1349488485@nixpkgs.nixlore.dev>
In-Reply-To: <257692.rc1339263401@nixpkgs.nixlore.dev>
References: <257692@nixpkgs.nixlore.dev> <257692.rc1339263401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257692#discussion_r1349488485
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/anki-sync-server.md b/nixos/modules/services/misc/anki-sync-server.md
> @@ -0,0 +1,68 @@
> [...]
> +## Alternatives {#module-services-anki-sync-server-alternatives}
> +
> +The [`ankisyncd` NixOS
> +module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/ankisyncd.nix)
> +provides similar functionality, but using a third-party implementation,
> +[`anki-sync-server-rs`](https://github.com/ankicommunity/anki-sync-server-rs/).
> +According to that project's README, it is "no longer maintained", and not
> +recommended for Anki 2.1.64+.

So the build-in server data seems compatible: just need to set the base path (SYNC_BASE) to /var/lib/ankisyncd/collections and it rolls.
The login token isn't compatible -- I get an auth error on switching from ankisyncd to anki's server and back, but data itself seems fine, which is what's most important.

With that I guess we really ought to make the switch, there's really no point in keeping both... I have mixed feelings as I just did the port to anki-sync-server-rs but rationally it's definitely for the best. There have been no release with the new server, so I'd go ahead and replace it, just keeping the SYNC_BASE for convenience.
(sorry for the delay, and rushing this in after it...)

I'll see about packaging the standalone server either this week or next week; anki 23.10 should now build fine with https://github.com/ankitects/anki/pull/2703 hopefully.
I'll also test this PR a bit more thoroughly, I've never used systemd's LoadCredential so I just don't get it without testing, but if it works it looks good to me.
