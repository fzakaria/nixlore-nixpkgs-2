From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: remove overuses of `with lib;`
Date: Mon, 16 Sep 2024 14:24:11 +0000
Message-ID: <208242.c2353077817@nixpkgs.nixlore.dev>
In-Reply-To: <208242@nixpkgs.nixlore.dev>
References: <208242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-2353077817
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing is *just 1 sed call away*, that's how you get random errors you don't know the reason of. I don't like having to check a large number of diffs to make sure I haven't use `mdDoc` anywhere it wasn't suppose to be used no matter how unlikely it is, especially for something that hasn't changed since it was committed (description).

Prefixing 1 with `lib.` isn't much work, but if you have a large number of options adding `lib.` it adds up (I'm looking at `lib.types`), and it isn't just a *1 sed away* this time. 

If inheriting provides the improvements I don't think the majority of the PRs even fulfill that bar. Adding enforcements that are not automatically handled raises the bar for contribution, which is not something you'd want to increase even more for Nix, keep it to things that are automatically handled, like `nixpkgs-fmt`.
