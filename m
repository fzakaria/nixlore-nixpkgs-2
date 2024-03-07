From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: Allow adding external plugins
Date: Thu, 07 Mar 2024 20:01:19 +0000
Message-ID: <259275.c1984328570@nixpkgs.nixlore.dev>
In-Reply-To: <259275@nixpkgs.nixlore.dev>
References: <259275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259275#issuecomment-1984328570
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I would prefer to use the `XCADDY_SKIP_BUILD` approach I shared earlier, but I don't have a very strong opinion on this.

This does look quite nice — `xcaddy` is the upstream-supported way to do this so there's less maintenance burden with this approach?

---

Edit: Yes, this is _very_ nice. Something like this?

-   [`fetchXCaddy`](https://github.com/fore-stun/flakes/blob/1bc06ffa7b99c57971f7a2a2e83e64a2fd2b05f2/servers/caddy/fetchXCaddy.nix)
-   [`caddyWith`](https://github.com/fore-stun/flakes/blob/1bc06ffa7b99c57971f7a2a2e83e64a2fd2b05f2/servers/caddy/caddyWith.nix)
-   [`caddy-extended`](https://github.com/fore-stun/flakes/blob/1bc06ffa7b99c57971f7a2a2e83e64a2fd2b05f2/servers/caddy/caddy-extended.nix)

(I can foresee one might wish to use `fetchXCaddy` and `caddyWith` separately.)

Further edit: the rev needs pinning; I've changed `plugins` to an attrset from the repo to the revision. I'm not sure whether this will work.
