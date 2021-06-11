From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Fri, 11 Jun 2021 10:49:15 +0000
Message-ID: <113661.c859494470@nixpkgs.nixlore.dev>
In-Reply-To: <113661@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#issuecomment-859494470
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> More generally, maybe I misunderstood the purpose of `lib`... Where should I locate well-documented general purpose functions that I find useful to use in many places (e.g. `coq` and `coqPackages`) and that other people might find useful too? Keeping it as it is today has limits: why would one expect to find `switch` inside a piece of lib called e.g. `coq.lib`?

I think the main point is that adding functions to lib means endorsing their use as part of nixpkgs. We need to take care to some extent that we don't unnecessarily increase the complexity of nix code in nixpkgs, for example not all contributors have a background in functional programming and already find some concepts we employ regularly hard to grasp. I think especially with an emphasize on function composition in `preds` there is a small danger of contributing to this problem. OTOH, we already have facilities for function composition in `lib` and the addition would be unlikely to immediately transform the whole repository.
