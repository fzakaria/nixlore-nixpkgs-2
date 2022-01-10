From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: Refactor eclipse plugin support to leverage p2
Date: Mon, 10 Jan 2022 10:16:26 +0000
Message-ID: <148006.c1008722353@nixpkgs.nixlore.dev>
In-Reply-To: <148006@nixpkgs.nixlore.dev>
References: <148006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148006#issuecomment-1008722353
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workflow is pretty bad for manually finding dependencies to be honest. Yes one approach is just installing something manually and searching the list of installed packages to see what ends up getting installed. Something else I find myself doing is manually scanning through feature and package listings under update sites. Unfortunately not all third-party update sites provide a useful web view, and I'm not aware of any other (convenient) tools for querying them.

One reason things are so awkward is that I've smooshed together the concepts of "update site" and "plugin set to install" into a single entity. It's kind of difficult to describe the limitations and possible tradeoffs succinctly, but basically there are two steps to the process of preparing and installing a set of plugins:
- Determine the subset of a p2 repository to mirror locally. This does *not* use the resolver, and doesn't properly chase dependencies into other repos, meaning more manual iteration is needed.
- Determine the plugins from that repository to install. This *does* use the resolver, but can only operate over the repositories and plugins we've actually mirrored.

As I alluded to in the last comment, it would be possible to have better ergonomics for resolving dependencies (generally the same experience as manually installing plugins in Eclipse), by supporting mirroring important repositories in their entirety instead of just subsets. The costs of choosing to mirror an entire repo this way would be:

- Much higher disk use during installation.

- Difficulty of finding snapshot of repositories with a stable hash.

But this would be on an opt-in basis. Simple plugins and those already defined could continue to work the same way, but those with dependencies on plugins in the release repo, like MAT, would be much easier to define if the release repo were available in its entirety.

Sorry for dumping all these huge walls of text on you one after another, it might be a bit of an overload. But talking it out has helped me work through some things, I think I'll take a crack at separating out the "repository" and "plugin" concepts, see if I can land on a model that's easier to work with.
