From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Introduce `types.raw` and `types.unconditional`
Date: Mon, 02 Aug 2021 20:57:20 +0000
Message-ID: <132448.c891327062@nixpkgs.nixlore.dev>
In-Reply-To: <132448@nixpkgs.nixlore.dev>
References: <132448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132448#issuecomment-891327062
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`unconditional` is neat!

However, I don't think `pkgs` is a valid use case for `raw` and I don't know what would be.

The crux of it is that "attrsets and lists can be big" is not a good intuition. Let me explain.

The thing is, you can always insert a minimal check. For an option to make sense it must be used in some way. The minimal way of using a thunk is to evaluate it to weak head normal form (whnf)*. This means that we always have the opportunity to put a check in front of the config's thunk, so that the check evaluates it to whnf _and_ shallowly checks the type before returning it to whatever needed the value. The overhead of this is absolutely tiny compared to the rest of the module system and does not increase with value size, no more of the value is evaluated than would be without the check.

Of course this is only possible because of the fact that definitions are only checked when used. That doesn't usually feel like a relevant property and there's something unpleasant about it, but it works out rather well.

Another thing to note is that whnf doesn't always give you a lot of information, but discerning between types like int, list, attrset, string, bool is possible and useful.

I guess another way to put it is that checking whnf only doesn't increase strictness and is therefore of constant time (and small, because what can you really do).

\* I don't think whnf has been defined anywhere for Nix, but the concept applies. It's essentially `Expr::forceValue`; the minimal amount of work before you can get any information out of it that is not an implementation detail.
