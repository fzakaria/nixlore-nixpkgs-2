From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add exe attribute to packages
Date: Tue, 08 Feb 2022 14:05:50 +0000
Message-ID: <158461.c1032645682@nixpkgs.nixlore.dev>
In-Reply-To: <158461@nixpkgs.nixlore.dev>
References: <158461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158461#issuecomment-1032645682
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding derived attributes like `exe` means that packages can't have their own attributes that happen to be named `exe`.

That wasn't quite the case. Defining the attr worked just fine and I've updated the solution so it can be read back as an attribute as well.
A change to user code is only necessary if their derivation defines both `exe` and `meta.mainProgram` and it needs to read back the `exe` attr not just in the builder but in Nix code.

> It also adds an extra thunk to every package, which does eventually add up if we were to do every derived package value in the same style.

Allocations are up by 0.45%. Final heap size is up by a slightly higher amount of approximately 0.7% (it gets rounded). CPU time is too noisy in the evaluation report. It shows an "improvement" in the previous report, but total allocations are a more usable proxy for time, so probably also near 0.45%. See https://github.com/NixOS/nixpkgs/pull/158461/checks?check_run_id=5092093463 or latest report in the commit statuses.

> which does eventually add up if we were to do every derived package value in the same style.

I agree that we should only do it for _very_ few; certainly not every derived value.

@Synthetica9 

> Wouldn't there be a lot of duplication for not a lot of gain?

In absolute terms, yes there would, but it is not a maintenance hazard.
Bad data is harder to recover from than missing data.
This would be somewhat of a tangential discussion though, that we don't have to resolve in this PR.
