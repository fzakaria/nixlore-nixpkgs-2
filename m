From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] powerdevil: backport fix for debug log spam
Date: Sat, 22 Aug 2020 18:45:16 +0000
Message-ID: <94301.c678677136@nixpkgs.nixlore.dev>
In-Reply-To: <94301@nixpkgs.nixlore.dev>
References: <94301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94301#issuecomment-678677136
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yikes, sorry for the spam, everyone. It seems to have happened when I swapped base branches on this PR. I'll try to remove people.

EDIT: OK, that worked... hopefully it also removed everyone from the subscriber list of the PR, which I can't see or change. Note to self / posterity: don't retarget PRs from master to a nixos release branch (or probably vice versa), because you can't do that atomically at the same time as pushing a rebased branch, so github automatically adds all code owners of anything that differs between master and the release branch as reviewers to your PR 🤯 guess I should have just created a new PR... geez

EDIT 2:
```
<samueldr> kini: use `git merge-base` and rebase on that
<samueldr> force push first, which should be a no-op, and then you can change
<kini> samueldr: Ah, that's a good idea, didn't think of that. Thanks! I'll keep that in mind.
<kini> so it'll be like, 1) rebase on the merge base 2) force push 3) retarget the PR 4) rebase on the release branch 5) force push again
```
