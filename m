From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: automatically md-convert option descriptions
Date: Fri, 05 Aug 2022 15:06:18 +0000
Message-ID: <183491.c1206561473@nixpkgs.nixlore.dev>
In-Reply-To: <183491@nixpkgs.nixlore.dev>
References: <183491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183491#issuecomment-1206561473
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm going to hazard a guess that this is because we now call mergeJSON.py twice on some options, and that script prepends nixos/modules/.

ugh, didn't think to check that. this pr calls mergeJSON twice because it was so slow, after https://github.com/NixOS/nixpkgs/pull/185056 we can do away with that check again. we'll amend that PR soonish.

> Can we avoid this ugliness, by evaluating the lazy options from the full nixpkgs dir? (not even sure what that means)

only at great cost, the full nixpkgs dir is ten times the sizes of the nixos subdir. we really don't want to copy all that stuff if we don't have to.
