From: "Church-" <Church-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin 10.5.5 -> 10.6.0
Date: Wed, 29 Jul 2020 14:54:16 +0000
Message-ID: <93654.c665713339@nixpkgs.nixlore.dev>
In-Reply-To: <93654@nixpkgs.nixlore.dev>
References: <93654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93654#issuecomment-665713339
X-GitHub-Login: Church-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It overall looks good. From what I see:
> 
>     * You should squash your commits. Probably into 2 commits: one for the package update, and one for the module change,
> 
>     * The state dir could probably be a module option. This way someone can just choose to set a version-independent folder and never worry about it (but I guess this is an option),
> 
>     * You should probably add a release note in `nixos/doc/manual/release-notes/rl-2009.xml` to warn users of the configuration change
> 
> 
> (If you need help with point 2, reach out)
> 
> > @lsix My only question is, does this mean setup will have to be done anew after every upgrade?
> 
> As it is, yes (for every « major » upgrade ; not for a minor, such as 10.6.0 -> 10.6.1). We might want to be a bit more clever about this, and maybe ass a `preStart` script that will check if the current state dir is empty and if an older one can be found, then copy from the old one to the new and let jellyfin take care of the internal structure upgrade.

All good points, a preStart step might be a good idea ya.

As far as squashing git commits, things are somewhat inter leavened I believe. Package updates and module updates in the same commits.

Guess the best way might be reverting/deleting the module updates in a new commit, squash, and then make a new commit with module updates ya?
