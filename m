From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Fri, 16 Jul 2021 09:03:17 +0000
Message-ID: <128749.c881293498@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-881293498
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > takes a fetchurled lock file as an input
> 
> That wont work for everything because upstream does not always provide an (up to date) lock file.

While true, I do not think it's relevant to my comment. It is a more general problem but the solution is easy enough: make a PR to update the lock file, and fetch from the PR. Preferably tag it in the fork as well to avoid loss on rebase, but that's yet another topic.

> > fetches the modules using fetchurl during the build
> 
> npm can take anything as a downloaded file and we already fetching random git repos in nodePackages right now.

I intended `fetchurl` as an example. Any derivation can be used, including those of `fetchgit`.
