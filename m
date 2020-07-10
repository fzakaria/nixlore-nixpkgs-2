From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marwaita: init at 2020-07-01
Date: Fri, 10 Jul 2020 09:40:55 +0000
Message-ID: <92336.c656586433@nixpkgs.nixlore.dev>
In-Reply-To: <92336@nixpkgs.nixlore.dev>
References: <92336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92336#issuecomment-656586433
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > For the runtime testing its sufficient to trust the PR author.
> 
> In most cases including this one maybe yes, but what about new authors and init prs?

Init PRs are very low-stake: The worst that's going to happen is that we have a new not-quite-working package in the repository. Basically the author has no incentive to do that on purpose, so its relatively unlikely. They will have tested it at least for their use-case. If it does happen, someone is going to notice at some point and fix it / disable it. Either way the worst-case is both "not so bad" and "pretty unlikely".

New authors (or anyone) making changes to existing things might be a bit more tricky, since here the worst case is that it breaks someones setup and the testing burden is "any usecase some nixpkgs user might currently have for the package" which the PR author probably didn't test for. Still, I'd argue that static checks (i.e. builds fine and tests pass) are sufficient in most cases. If something does break on runtime, that's why the channel is called unstable. Its a motivation for the package maintainer to add more/better static checks.

This basically goes back to my personal definition of the unstable channel: We have tested that nothing obvious breaks (`nix-review`), but things might break on runtime. That's similar to what most other distros call "unstable", with the added benefit of easy rollbacks.
