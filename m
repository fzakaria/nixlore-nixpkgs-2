From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Wed, 14 Jul 2021 22:05:43 +0000
Message-ID: <128749.c880240710@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-880240710
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect this fetcher to be implementable as a non-fixed output recursive derivation that
1. takes a `fetchurl`ed lock file as an input
2. fetches the modules using `fetchurl` during the build (during the derivation build in case of (general) recursive Nix or after the current derivation in case of ret-cont RFC40 recursive Nix)
3. creates a link farm in `$out`

Recursive Nix is implemented but experimental, so while we could try it today, we can't use it by default in Nixpkgs. Eelco has raised a concern

> Probably we should also disallow instantiating/building fixed-output derivations (specifically, those that access the network[...])

However, I believe the impurity can be [addressed](https://github.com/NixOS/nix/pull/3205#issuecomment-879975406) without disallowing it. If for whatever reason that doesn't work out, this idea seems to be compatible with RFC40 ret-cont recursive Nix; a more restrictive form of recursion. Perhaps even RFC92, although I really can't confirm that now.

With this solution on the horizon, I believe we can use this PR in the interim without creating a _structural_ problem for Nix's perceived reliability.
