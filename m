From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Sun, 09 Jan 2022 17:09:31 +0000
Message-ID: <140774.c1008337527@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-1008337527
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right, I see. Since the env-var approach makes no distinction whether the reference is used or not, it's always set. Whereas we get this 'for free' at the moment with DCE?

Exactly. I think we could make a hack in the `Paths_*` module generation, using that the only "problematic" reference is `out` and the prefix is always set to `out`: We could not emit the `get*` things for paths that are equal to or below `prefix` if `bindir` is not below `prefix`. In theory, it should not emit any problematic references anymore and fail if there would be a reference cycle with or without DCE.

But this is a hack, really, and specific to nixpkgs.
