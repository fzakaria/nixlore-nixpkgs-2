From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Sun, 27 Nov 2022 22:27:13 +0000
Message-ID: <201859.c1328355128@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1328355128
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sx will be fixed #203279 mons could also switch to patsh

Those were examples, there are much more users of `resholve` and, like someone posted above, there is also non-resholve packages that are widely used (`openjdk11` is one example).

> But if nobody steps up to do that work, we _have_ to mark it insecure there. Let's merge this now and backport in a few days only if nobody patches python2 on the stable branches.

I think it is pretty clear for now that most people are against the backport of this PR, even considering the risks of not having the patches.

I can try to work in adding the patches, but I really don't see why we shouldn't just target them to `master` instead of `release-22.11` at this point. I would much prefer that we just patch `python27` for now, and add a `lib.warn` instead of just breaking all packages that depends on `python27` on unstable at this point.
