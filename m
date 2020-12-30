From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] [treewide]: drop some packages that have been broken for over a year
Date: Wed, 30 Dec 2020 03:32:32 +0000
Message-ID: <106625.c752315689@nixpkgs.nixlore.dev>
In-Reply-To: <106625@nixpkgs.nixlore.dev>
References: <106625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106625#issuecomment-752315689
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it would be good to write the names of these removed packages in a text file and store it somewhere in the repo, so that it would be found with a simple grep of the repository for the name of the software.

I noticed that there are a lot of entries in `pkgs/top-level/aliases.nix` where a package name is aliased to a `throw`, explaining that the package has been removed from nixpkgs for some reason or another. That seems like a better solution than my suggestion of just creating a text file somewhere, especially since it will cause a conflict if someone tries to re-add the same attribute name to `all-packages.nix`. That way, if someone forgets to search the repo or github before trying to write a new expression for one of the removed packages, they'll at least be forced to notice the existence of a prior expression when they get a build error during testing of their new expression (assuming they picked the same attribute name as the old expression had).
