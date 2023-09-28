From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/anki-sync-server: init
Date: Thu, 28 Sep 2023 00:58:38 +0000
Message-ID: <257692.rc1339390115@nixpkgs.nixlore.dev>
In-Reply-To: <257692.rc1339263401@nixpkgs.nixlore.dev>
References: <257692@nixpkgs.nixlore.dev> <257692.rc1339263401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257692#discussion_r1339390115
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

Right, that note in the README is what got us started in the nixpkgs thread -- I didn't realize it also explicitly mentioned 1.64.

As far as the protocol (and thus clients supported) go, anki-sync-server-rs uses the code from anki itself so they support exactly the same thing.
As long as someone keeps rebasing the small anki patch in anki-sync-server-rs I don't expect any breakage in the short-medium term; I've spent much more time getting anki 23.10beta1 to build on nixpkgs (because of the cargo vendor thing) than updating the standalone server patch :|

Long-term though I agree the standalone server is fragile so migrating to this makes more sense; when writing the nixosTest for ankisyncd I also painfully realized how non-nixos-y the old server is (having to run a command manually in the data dir to manage users), but I'd really like to be able to preserve data itself.

I'll try to run the built in anki server and compare data directories this weekend
