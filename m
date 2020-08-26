From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: convert patch series files to Nix expressions
Date: Wed, 26 Aug 2020 14:59:50 +0000
Message-ID: <96269.c680934703@nixpkgs.nixlore.dev>
In-Reply-To: <96269@nixpkgs.nixlore.dev>
References: <96269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96269#issuecomment-680934703
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Quilt is in no way made redundant by the Nix expression language. Nix does not provide a workflow for managing patches: applying patches to an unpacked source tree, editing, and reordering patches. By all means, let's remove the patch series files, but let's not justify it with false statements.

I didn't say that. I said that the file format is redundant if using the Nix expression language, which offers the same syntactical constructs (and more). There's no reason why Quilt itself couldn't be modified to produce Nix expressions. 

> By the way, as a maintainer, the only thing that was a bigger pain for me than dealing with Quilt, was dealing with lots of patches _without_ Quilt, so if anyone has suggestions there, I'm listening.

Have you checked out [git-series](https://github.com/git-series/git-series/)? It offers a lot of the functionality provided by Quilt, but integrated into git (so you have full patchset history and diffing). It also has really nice support for rebasing patches (each patchset has a base commit, and the history of all rebases is retained). Applying patches/fixing rejects can be done normally with git itself. Of course, you will have projects that do not use git, and since you're probably more interested in the distribution aspects of patchsets, there are probably places where you cannot replace Quilt itself. But again, I'm talking about the format.

I maintain a private overlay with a set of series.nix files for each of the pieces of software I have patches for, and while I don't have enough to justify using Quilt for the most part (and in the cases where there are conflicts/large numbers of patches/etc, I am generally working with the upstream repository), it's just a 1-1 translation between the two (indent everything by two spaces, stick square brackets around the ends, prefix with ./ to turn the paths into Nix paths, and add comments at the end of each line containing the commit message/mail subject to make things easier to browse through). One could easily imagine modifying Quilt itself to generate these.

I hope this clarifies things.
