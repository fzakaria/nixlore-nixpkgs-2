From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/strings: optimise hasInfix function
Date: Fri, 22 Apr 2022 15:33:53 +0000
Message-ID: <168175.c1106630736@nixpkgs.nixlore.dev>
In-Reply-To: <168175@nixpkgs.nixlore.dev>
References: <168175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168175#issuecomment-1106630736
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> regex caching does mean that large numbers of infixes increase memory usage

Although I'm searching over a small number of large strings, I too only use a handful of infixes. So this won't cause issues for me.

> evaluation with an old Nix

Since the `match` function was added in 2014, I don't expect many people to still be using such old versions that it is not supported. If we need backwards compatibility, I would suggest falling back to [this implementation](https://github.com/NixOS/nixpkgs/blob/9db95e0763a5c7efcdbc934e18c737b48cd88014/lib/strings.nix#L255-L263), which is still faster than the original. However this adds complexity from wrapping the function with `if builtins?match`.

A small breaking change is that it's no longer possible to use `hasInfix` over a derivation (to search for an infix within its store path). There was only [one case of this usage](https://github.com/NixOS/nixpkgs/pull/168175/commits/0d07c5ee26c175426376e0bc4ed133fd6522eac9) within Nixpkgs, which I fixed by only searching over the derivation name. For shorter infixes there is a chance the infix could appear within the store hash, so I think discouraging usage with derivations is a good thing, even if we bring back support by passing the input through `toString`.
