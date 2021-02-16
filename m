From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages: add @swc in separate directory
Date: Tue, 16 Feb 2021 12:40:28 +0000
Message-ID: <113294.c779811587@nixpkgs.nixlore.dev>
In-Reply-To: <113294@nixpkgs.nixlore.dev>
References: <113294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113294#issuecomment-779811587
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada The discussion of splitting packages most likely requires some more thought.

While it is true that splitting packages into individual directories makes certain tasks easier, such as integrating pull requests on a package-by-package basis which we commonly do with ordinary packages, the downside is that the amount of duplicate dependencies between packages will also grow substantially.

I expect the amount of generated code that needs to be stored in the Nixpkgs repository to grow quite considerably, especially taking into account that these days it becomes more and more common that many packages have dependencies on a large number of single-function micro packages that are frequently shared between projects.

Of course, it's never a bad thing to start experimenting -- what I'm really curious about is if we can compare both scenarios and evaluate in what ways the are better of worse. I expect that we may face all kinds of new challenges because of all that additional generated code that ends up in the repository.

Some time ago, I also discussed with @Mic92 a possible incremental generation scenario. Although nothing is visible in the node2nix repository yet, I did some local private experiments though.

However, I learned that the idea that I originally had (storing the data generated with NiJS as JSON objects that can be consumed again) is not really an easy solution, making things from a maintenance perspective a lot more difficult. Most importantly: that generated JSON code is not very easy to consume, and I learned that it can be done in a much more simpler way if we drop some the principles it was originally built on.

I have thinking about this new generation approach for a while, and I'm working on a proposal. I already started a couple of weeks ago, I hope I can find the time/energy to tell the community more about this soon.
