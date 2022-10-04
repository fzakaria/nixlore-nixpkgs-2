From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell language server fails to build on aarch64-darwin
Date: Tue, 04 Oct 2022 13:11:27 +0000
Message-ID: <194367.c1266974362@nixpkgs.nixlore.dev>
In-Reply-To: <194367@nixpkgs.nixlore.dev>
References: <194367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194367#issuecomment-1266974362
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks very much, that gives me enough to get going. I'll have a play, it may take some time, I seem to end up building a lot when doing this sort of thing.0

that shouldn‘t be the case. maybe you are not using a cached commit?  i am not sure what channel to follow with aarch64 darwin, but master is probably a bad idea. in fact having a look at hydra here: https://hydra.nixos.org/jobset/nixpkgs/nixpkgs-unstable-aarch64-darwin#tabs-jobs I see that all plugins are actually successfully being built (search for hls-). otoh hls itself has indeed failed in the step of building ormolu, so here things are getting complicated. Let me quickly describe the situation:

That this can happen at all is probably caused by some override which makes the ormolu hls uses slightly different from the one used in the hls-ormolu-plugin. That‘s a pretty frustrating situation in itself, but there were technical limitations and I had been working on hls for 2 full days at that point.

Anyway why can the one fail while the other doesn’t? Either the build is somehow flaky and the one job had luck while the relevant one didn’t or the override actually causes the linker problem to happen. I am not willing to place any bets, the first explanation maybe is a bit more likely, especially since our darwin builders have been shaky in the last weeks, but it could be something completely different.
