From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libredirect: fix on darwin
Date: Fri, 05 Nov 2021 07:26:43 +0000
Message-ID: <144653.c961678963@nixpkgs.nixlore.dev>
In-Reply-To: <144653@nixpkgs.nixlore.dev>
References: <144653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144653#issuecomment-961678963
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I ran `git bisect` on `libredirect` on darwin, below is the results. First bad commit is [5ca0265](https://github.com/NixOS/nixpkgs/commit/5ca02655057bb568f09b3aed4acee44e3f805291)

@siraben The commit before this also fails for me, but was cached. Were you testing with `nix-build --check`?

Both fixes in this PR are for issues caused by newer macOS versions. I expect the cached build was produced on an older macOS builder.

> 12 packages failed to build:

I think this is fine? Guessing these are new failures in packages now unblocked.

> I had to look up why the DYLD_INSERT_LIBRARIES thing was necessary at all, so it could probably do with a comment or something.

@risicle Added a comment and rebased the PR. 👍
