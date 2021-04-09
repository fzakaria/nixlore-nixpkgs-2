From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Fri, 09 Apr 2021 14:39:15 +0000
Message-ID: <118661.c816730085@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-816730085
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think a few questions should be answered to make this process even better (and the RFC mentions these):
> 
> * Auto-merging for PRs that have tests

I don't think that's a good idea, automation should be used to make things easier, but not to play the role of review/approval. Tests already increase confidence when merging, so that helps a lot.

> * I have a hard time with the distinction between `master`, `staging`, `staging-next` and equivalent stable branches. What goes where? How often are the branches merged into each other? This may just be my lack of insight... I think we need a way for an automatic label or a bot to ensure changes are sent to the correct target branches

That's something yet to be well documented, but there's an RFC for staging/staging-next. For stable releases we backport bug fixes and new packages.

> * Is there a way we could ask @ofborg to take a PR and also evaluate against the stable branch(es)? Say I make a PR with kernel updates. If I could just `@ofborg stable 20.09` and it duplicates all its checks with the additional set running against 20.09, that would be fantastic. Otherwise the turnaround time would likely double before updates hit stable (Unless we do it entirely in parallel but then we cannot `git cherry-pick`, can we?)

It should be possible with https://github.com/tibdex/backport
