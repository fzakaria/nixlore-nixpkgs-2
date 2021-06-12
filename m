From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ambee: init at 0.2.1
Date: Sat, 12 Jun 2021 15:00:43 +0000
Message-ID: <126326.c860064953@nixpkgs.nixlore.dev>
In-Reply-To: <126326@nixpkgs.nixlore.dev>
References: <126326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126326#issuecomment-860064953
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Would you be happier if we forked your upstream source to provide our own, or provided a similar Python package with an identical API that we can use as a drop-in replacement?
>
> This was already answered. Please don't repack my source in this repository was my request. I don't see how your suggestion is changing that.

The difference would be that users would no longer associate the software with you and they would surely go to nixpkgs to report bugs.

Another alternative would be requiring users to explicitly set `config.ambee.acceptThatThisPackageIsNotSupportedByUpstreamDevelopersAndIWillGoToNixpkgsToReportAnyIssues = true` to be able to install the package, or they would get an error that would make it even clearer. Would that be enough for you?

-----

We1 can remove the package but that should only be a last resort after we have exhausted all other options.

That is because in the absence of the package in Nixpkgs, every NixOS user would have to create their own `ambee` package if they wanted to use it. And no, `pip` is not an option since it simply is not reproducible enough.

----

1. Well, there is not really any “we” – NixOS currently has no policy about this so the responsibility falls on the individual maintainers adding the package (@fabaff).
