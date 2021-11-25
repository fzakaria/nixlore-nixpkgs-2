From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Kernels 2021-11-21
Date: Thu, 25 Nov 2021 11:46:49 +0000
Message-ID: <146868.c979136332@nixpkgs.nixlore.dev>
In-Reply-To: <146868@nixpkgs.nixlore.dev>
References: <146868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146868#issuecomment-979136332
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, sorry yesterday's wording was horribly poor, sorry! The issue I see is

* zen kernels are updated on their own, but never backported
* (all?) other kernels are updated in a different PR (i.e. this one) and always backported
* linux_zen: 5.15.2-zen1 -> 5.15.3-zen1 (#146633) was filed after this PR (which has an auto-backport label), linux_zen bump is now part of this PR
* backporting fails because linux_zen bump happened here, but was never ported to stable before.

I see several options:

* perform all updates in a single PR
* modify the auto-update script that is used by @TredwellGit to not touch linux_zen.

I don't have a strong opinion on what we'll do (because I don't use linux_zen), but I'd like to see this solved so that auto-backport PRs work again and I don't have to manually cherry-pick commits again.
