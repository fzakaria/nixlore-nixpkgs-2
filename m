From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: Allow adding external plugins
Date: Sun, 25 Feb 2024 15:28:32 +0000
Message-ID: <259275.c1962974820@nixpkgs.nixlore.dev>
In-Reply-To: <259275@nixpkgs.nixlore.dev>
References: <259275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259275#issuecomment-1962974820
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm... alright, let's give this another go (as one of the caddy maintainers in nixpkgs):

I see and acknowledge, that there is need for this. There has been for years.
And I also agree that maintaining out-of-tree variants of this is bad UX.

Upstream recently reignited the discussion regarding Go plugin support in https://github.com/caddyserver/caddy/issues/5183#issuecomment-1872557403, which turned out better than the year(s) before.
But it's still unclear, a big undertaking and low-prio, so we don't want to wait for it.

I do, however, not like, that this replaces current caddy package.
And I don't like how it exposes raw FOD hashes, but this is just how it is -- at least for now.

> which is significantly better than the alternative of random binaries made by `xcaddy`

`xcaddy` has multiple modes and does not have to build the binary. It can also bootstrap the file structure for us using `XCADDY_SKIP_BUILD=1`. This is also deterministic and reproducible.

And example for this, even if it needs some cleanup, e.g. removing `with pkgs;`, can be found here: https://github.com/emilylange/nixos-config/blob/f49eaf2f1deca07eb0dc76d0ae426c9651b1d446/packages/caddy/default.nix

---

How about the following:

We keep the current `caddy` drv as is, and add a `with-external-plugins` in `passthru`.

Users who need external plugins can use that via `caddy.with-external-plugins {}` and don't have to do the whole `.override` dance.

This also comes with the added benefit, that the `vendorHash` can be left empty by default to use `lib.fakeHash` instead of the vanilla caddy-without-plugins one.
Meaning there is less confusion if one forgets to override that.

 I think I would prefer to use the `XCADDY_SKIP_BUILD` approach I shared earlier, but I don't have a very strong opinion on this.
