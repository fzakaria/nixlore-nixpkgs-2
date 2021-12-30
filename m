From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Packaged extra JAX libs
Date: Thu, 30 Dec 2021 22:48:43 +0000
Message-ID: <152754.c1003204137@nixpkgs.nixlore.dev>
In-Reply-To: <152754@nixpkgs.nixlore.dev>
References: <152754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152754#issuecomment-1003204137
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, my preference is to keep PRs as small as possible. Would you mind sending PRs for each package independently?

Sure, can do that - but note that some packages are inter-dependent (e.g. `elegy` -> `dm-haiku` -> `jmp` or `flax` -> `optax` -> `chex` -> `dm-tree`), which means somewhat complicated submission process.

What do you think about grouping the dependent packages into PRs? That would mean the following PRs list:
1. objax
2. dm-tree + chex + optax + flax
3. jmp + dm-haiku
4. deepdish + treeo + treex + fix to tensorboardx + elegy

There's still a dependency from (4) to (2) + (3) but at least that's one dependency and the rest can proceed independently.

Of course, if you still prefer individual packages - we can do that as well, it will just take longer because we need to do many of them sequentially then.
