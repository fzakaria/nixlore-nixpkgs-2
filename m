From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Introduce `types.raw` and `types.unconditional`
Date: Mon, 02 Aug 2021 22:43:45 +0000
Message-ID: <132448.c891381710@nixpkgs.nixlore.dev>
In-Reply-To: <132448@nixpkgs.nixlore.dev>
References: <132448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132448#issuecomment-891381710
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Good point. But doing such an extra check can be done by `types.addCheck`, and `types.raw` can be the used as its base type.

However, after thinking about it, I think you're right, we don't need `types.raw`. The real motivation was to be able to replace all those `types.attrs` and `types.unspecified` with something better (since those two have weird merging behavior). However as you say, we need to evaluate values at least to WNHF, which for atomic values like ints/strings/bools/etc means evaluating the whole thing.

The only place we could therefore use such a `types.raw` is for `attrsOf raw` and `listOf raw`. However, instead of using `types.raw` for this, we should instead implement it as an unchecked `types.attrs`/`types.list`, which explicitly only checks for `isAttrs`/`isList`, without making any attempts at merging multiple definitions of the same attribute. This then doesn't need to involve the module system really and can be implemented via the type interface.

Or maybe we should still just have `types.raw`, but we don't need to do the whole "not processing any `mkIf`'s, etc." involving the module system. Instead we can simply implement it defining a new type with `merge = mergeOneOption`. Additional checks, e.g. for it being an attribute set, can be added with `types.addCheck`. Or alternatively `types.attrsOf types.raw` works too.
