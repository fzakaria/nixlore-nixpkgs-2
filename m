From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Merge pull request #155048 from mweinelt/python2-must-die"
Date: Mon, 07 Feb 2022 01:37:35 +0000
Message-ID: <157959.c1030987426@nixpkgs.nixlore.dev>
In-Reply-To: <157959@nixpkgs.nixlore.dev>
References: <157959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157959#issuecomment-1030987426
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then again, the average user will probably do something like, "Why am I getting a python is deprecation error, when I'm not using it?"

That's thinking at the trunk, while we're considering leaf packages here.

I agree that if the deprecation starts at a level low enough that is un-actionable, it wouldn't be useful.

In this particular scenario, the leaf packages that *still build* would have to be mentioned in the notice, somehow. For packages that currently are broken the value would be much much less.

The target of removal was `pygtk`. A good message would state something like `%s depends on pygtk, which is slated for removal by 20yy-mm-dd.`. I'm not sure if it's possible to do in some form of automatic manner.

This way "base" users would have a message explaining *which* package is at fault. While it would be generally unactionable for "base" users, they would be given some time to look for alternatives. More involved users would have a warning (ideally for a full release cycle) about the impending change, and some of them, hopefully, would be able to schedule some time to look at the issue.
