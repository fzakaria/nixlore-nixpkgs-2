From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Mon, 01 Mar 2021 10:21:29 +0000
Message-ID: <112477.c787834029@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-787834029
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hello @mkg20001!

> - the .git directories in the mix-deps drv were non-deterministic, thus breaking build
>   - copied some code from nix-prefetch-git to make them deterministic

Very nice find, I hadn't thought about that. What do you mean by breaking the build, though? To my understanding, having an non-deterministic doesn't lead to a compilation failure.

Is the removal of git directories, etc. the reason the lock check fails?

Probably completely out-of-scope for this PR, but I wonder if we could extract `make_deterministic_repo` and make it available globally for nixpkgs, this seems very useful for a lot of cases.

> - afterwards mix was complaning there was no git command
>   - added git via beamDeps

I'm not seeing this change in your diff, could you point us to it?

> - mix was complaning the git deps were out of sync with the lock
>   - i made it stop complaning about things being out of sync using a patch to elixir

I've looked a bit at your patch, and to my understanding, this effectively ignores the lock check failure, is this correct? If so, I unfortunately don't think this would be a good idea to integrate the patch into nixpkgs, as the lock check is useful for both NixOS users in development mode, and for us to check that the mix deps is not out of sync (e.g. when someone updates a package, but forgets to update `depsSha256`, or if we have made a mistake in `fetchMixDeps` / `buildMix`).

> - it was trying to wrap some of the executables that weren't executable
>   - i made it stop doing that

Do you mean that the wrapping that sets the `RELEASE_TMP` variable? Is it the executable bit that weren't set?

Thank you!
