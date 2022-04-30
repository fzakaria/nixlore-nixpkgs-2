From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM needs additional maintainers (mainly for updates)
Date: Sat, 30 Apr 2022 17:30:25 +0000
Message-ID: <171047.c1114024520@nixpkgs.nixlore.dev>
In-Reply-To: <171047@nixpkgs.nixlore.dev>
References: <171047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171047#issuecomment-1114024520
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should try making the experience of bumping `llvmPackages_git` better as a first step and try to keep it up to date. Ideally, then, adding the latest version is just copying a bunch of files and selecting a tag instead of a commit. An idea I have would be to have some kind of script which bumps `llvmPackages_git`, tries to build chromium and then creates a PR for it. Having a machine that does this weekly or so would be awesome (I'm unsure if we could get @ryantm's `nixpkgs-update` to do it, but I think even if we could, the machine would surely die or timeout the `nixpkgs-review` of the change).

It would be lovely if we could delete older LLVM version or alternatively consolidate the expressions for different versions, but I'm afraid that that's not attainable without a *lot* of work. We are partially responsible for this as well, since we force divergence in the expressions by upstreaming stuff that makes packaging in nixpkgs easier :)

I'm happy to be a more official LLVM maintainer, but unsure how much actual time I can contribute, as a lot of it already goes into Haskell.

Edit: Also: Maybe we want to make a “formal” llvm team.
