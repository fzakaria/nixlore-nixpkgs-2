From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/anki-sync-server: init
Date: Wed, 27 Sep 2023 21:53:38 +0000
Message-ID: <257692.rc1339263401@nixpkgs.nixlore.dev>
In-Reply-To: <257692.patch.8fe9c18ed398@nixpkgs.nixlore.dev>
References: <257692@nixpkgs.nixlore.dev> <257692.patch.8fe9c18ed398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257692#discussion_r1339263401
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

I'm curious where did you see that? It works fine with 2.1.66 and I already have it patched for the 23.10 beta that does require an update; so it seems fine to use as far as I'm concerned:
https://github.com/ankicommunity/anki-sync-server-rs/pull/76
(I haven't submitted it to nixpkgs yet because it requires https://github.com/ankitects/rust-csv/pull/1 or equivalent to build anki itself and I didn't get any feedback from upstream yet; but I have it all ready along with a trivial nixosTest...)

We were discussing the future of anki-sync-server-rs vs the built-in server in an old PR here: https://github.com/NixOS/nixpkgs/pull/224366#issuecomment-1714697175

I guess since you've done the work now we can keep both in parallel for a while; I was mostly curious about the compatibility of the server data since users aren't too bad to configure again.
