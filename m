From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 14.0.5 -> 14.1.0
Date: Mon, 26 Jul 2021 21:56:54 +0000
Message-ID: <131017.c887053956@nixpkgs.nixlore.dev>
In-Reply-To: <131017@nixpkgs.nixlore.dev>
References: <131017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131017#issuecomment-887053956
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What you're describing is stale, not stable. You're just locking in the bugs and issues that exist at a certain point, refusing to fix them.

New releases not only fix bugs but also introduce them - especially when these releases introduce features.

And if 6-month old software is "stale", then frankly 90% of the internet is running on extremely stale software - and it's not accidental or due to laziness.

> a slow trickle of updates is much easier to handle than jumping multiple versions all at once when the next version of NixOS comes around

That is the whole *point* of the stable branch. A user who is using the stable branch already accepts that a "big" (not that big, it's only 6 months) upgrade is going to happen every 6 months. This is something that can be planned for and pre-tested. A continual trickle of updates means every time you think you're just updating to make sure you're security patched, oops, it could break everything - hope you were planning on staying late tonight...

Incidentally if it's not safe to skip versions in upgrades for GitLab, then that itself is something I would worry about a *lot*, as it implies that a user's system that gets neglected for a few months (perhaps an auto-update trigger got broken?) would be in for trouble the next time they do update. So really, if that's the case, then any user's system is *potentially* going to fall victim to this - which would make me want to pre-plan updates even moreso rather than have them quietly trickled out to me on a "stable" branch.

> If GitLab is not a leaf package in your setup, I'm not sure what you're doing, but it probably falls outside any usage we can reasonably account for.

GitLab is a package that exposes APIs left, right and centre. People build all sorts of integrations with GitLab that may be sensitive to all kinds of subtleties and corner cases.
