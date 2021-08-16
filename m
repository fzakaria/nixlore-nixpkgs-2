From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: outdated runner fails silently
Date: Mon, 16 Aug 2021 16:42:28 +0000
Message-ID: <120263.c899656129@nixpkgs.nixlore.dev>
In-Reply-To: <120263@nixpkgs.nixlore.dev>
References: <120263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120263#issuecomment-899656129
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that this leads to unexpected situations which are hard to address even if one identified the outdated runner as the underlying issue. Your proposal would work: package the binary release and run it with `buildFHSUserEnv`.

On the other hand, we'd essentially denixify the derivation which is kinda sad as we already have a package which is built from source and runs all the tests. I still wonder if there's a viable way to have an outdated runner still accept and execute jobs. Of course, this approach might create problems of its own as GitHub obviously assumes that runners are always updated to the latest version before running any jobs. I don't know, however, how likely that is going to cause issues. Having an outdated runner accept jobs isn't a permanent solution; users should still update as soon as they can but it prevents the runner from stopping working for no apparent reason.

We could introduce an additional package `github-runner-bin` and make both derivations work with the NixOS module as a middle ground.
