From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: 2022-01-07 -> 2022-25-07, add README
Date: Wed, 10 Aug 2022 18:11:49 +0000
Message-ID: <182840.c1211078988@nixpkgs.nixlore.dev>
In-Reply-To: <182840@nixpkgs.nixlore.dev>
References: <182840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182840#issuecomment-1211078988
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tbh I'm not sure how to best proceed here but I lack time for a proper review anyway so I'll leave it up to others that know LLVM and the patches much better.

Reviewing the patches seems almost impossible without reproducing them (without the context of the merge conflicts, the build errors, etc. one simply often lacks context to understand the changes (if they aren't trivial)). This being your first Nixpkgs contribution doesn't make things any easier, unfortunately (thanks though!). If the author is already a regular LLVM contributor that knows the process one can usually often assume that things are in a good enough state.

Things that usually help and are good practice:
- Using the correct commit message format
- Briefly documenting relevant changes/decisions (why was something non-obvious changed that way) - e.g. in the commit message (that's usually the best place)
- Documenting the tests (exact build commands and what worked and what didn't + trying to build some other package(s) with `llvmPackages_git`, etc.)

And in this case `llvmPackages_git` is unfortunately so outdated that I don't even know how to best proceed. I would've probably copied everything from `pkgs/development/compilers/llvm/14/` to `pkgs/development/compilers/llvm/git/` (as lots of relevant/important changes were IIRC only applied to `14` (I didn't re-check the Git history though) - which is bad - this should've been caught by reviewers), then I'd re-apply the few(?) changes that were only applied to `llvmPackages_git` and then I'd bump the version in a final commit.
