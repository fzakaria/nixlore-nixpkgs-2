From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git with override `withLibsecret = true` fails to build, tests fail
Date: Sat, 15 Oct 2022 01:28:40 +0000
Message-ID: <195891.c1279625152@nixpkgs.nixlore.dev>
In-Reply-To: <195891@nixpkgs.nixlore.dev>
References: <195891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195891#issuecomment-1279625152
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you by any chance using ZFS? Apparently those two tests regularly cause issues when using ZFS or rather UTF-8 normalization: https://github.com/NixOS/nixpkgs/pull/191423
> 
> It should be fixed by https://github.com/NixOS/nixpkgs/pull/191423 either way though as that disables the two problematic tests. You can either cherry-pick that commit or wait until it lands in master / any channels: https://nixpk.gs/pr-tracker.html?pr=191423
> 
> Alternatively you can use `doInstallCheck = false` (I'd probably recommend that anyway as the tests take a significant amount of time, tend to fail for unrelated reasons, and I'm not sure if they've ever catched a Nixpkgs regression (they're more useful for upstream/development but we run them just in case)).

Yes, I use ZFS. I already disabled the install checks. This is good to know.

Not mecessarily going to concern myself with it, but can I cherry pick a commit with `overrideAttrs` using a new `src`?

Why is `doInstallCheck` true by default?
