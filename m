From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: remove overuses of `with lib;`
Date: Mon, 16 Sep 2024 15:41:16 +0000
Message-ID: <208242.c2353274423@nixpkgs.nixlore.dev>
In-Reply-To: <208242@nixpkgs.nixlore.dev>
References: <208242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-2353274423
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nothing is just 1 sed call away, that's how you get random errors you don't know the reason of. I don't like having to check a large number of diffs to make sure I haven't use mdDoc anywhere it wasn't suppose to be used no matter how unlikely it is, especially for something that hasn't changed since it was committed (description).

I encourage you to look at https://github.com/NixOS/nixpkgs/pull/303841 to see how we did it.

Also I would like to keep this issue somewhat on topic and about ``with lib`` and not past treewide changes.

> Prefixing 1 with `lib.` isn't much work, but if you have a large number of options adding `lib.` it adds up (I'm looking at `lib.types`), and it isn't just a _1 sed away_ this time.

For that reason it is also acceptable to use inherit and currently what to use is a maintainer decision.

> If inheriting provides the improvements I don't think the majority of the PRs even fulfill that bar.

It is very small and for all places which are not called a thousand times (so basically everything outside lib places) it is negligible. The lib areas have special rules anyway because of their special purpose.

> Adding enforcements that are not automatically handled raises the bar for contribution

We have tooling like nixf-tidy https://github.com/nix-community/nixd/tree/main/libnixf#nixf-tidy that can provide that for common patterns but someone needs to code a high quality linter that detects those things and reports them. I personally lack completely the knowledge to write something like that but maybe you can help here out?
