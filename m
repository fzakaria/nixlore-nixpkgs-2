From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Write meta attribute as JSON into the derivation
Date: Wed, 20 Sep 2023 13:34:09 +0000
Message-ID: <256296.c1727744531@nixpkgs.nixlore.dev>
In-Reply-To: <256296@nixpkgs.nixlore.dev>
References: <256296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256296#issuecomment-1727744531
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Aren't CA derivations still an experimental feature? We can't rely on them like this.

They are of course, I meant that long term we have a solution for this issue so it's less impactful than it may seem.

> Metadata changes should not cause rebuilds and should not be part of the output.

The way I see it is that CA derivations are exactly the idea behind this, trivial changes shouldn't impact the whole recompilation of the tree.

> Metadata changes should not cause rebuilds and should not be part of the output. That's not metadata, that's data. If the maintainers of glibc change we shouldn't rebuild the world.

There are two conflicting shoulds:

1) we should have good automation for security vulnerabilities
2) metadata shoudn't impact rebuilds

I do think (2) brings so many good things that we can delay (1) should until CA derivations are stable.
