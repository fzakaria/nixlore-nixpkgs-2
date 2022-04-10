From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.pycurl: disable failing tests, add SuperSandro2000 as maintainer
Date: Sun, 10 Apr 2022 22:04:58 +0000
Message-ID: <168154.c1094378969@nixpkgs.nixlore.dev>
In-Reply-To: <168154@nixpkgs.nixlore.dev>
References: <168154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168154#issuecomment-1094378969
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We got the history a bit messy, with this commit merged in two copies

That's why I would prefer ["daggy" fixes](https://stackoverflow.com/a/2925419/674064). With them, the _same_ fix commit could be merged into all affected branches _without_ cherry-picking or rebasing. But AFAIK they're against nixpkgs policy or at least against common nixpkgs practice.

> and also reverted twice

Unless I'm unaware of something, 32f42705ff7070bb32dcc3c4fecddd444a795344 is and will be the only (partial) revert regarding this. Unless the branches are being merged in an unexpected order, this should be fine and this one revert will undo the test deactivation from both copies of the workaround.

> but hopefully people won't get tangled in that during bisection or something.

I hope it will even facilitate bisection, as more packages will now be buildable in revisions in which they otherwise wouldn't have been buildable.
