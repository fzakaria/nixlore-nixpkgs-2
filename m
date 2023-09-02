From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add ensureRoles option to ensureUsers
Date: Sat, 02 Sep 2023 09:58:02 +0000
Message-ID: <252071.c1703786431@nixpkgs.nixlore.dev>
In-Reply-To: <252071@nixpkgs.nixlore.dev>
References: <252071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252071#issuecomment-1703786431
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'd personally be a bit apprehensive about potentially deleting database state without user interaction.
> 
> For an _ensure_ option, I wholeheartedly agree, but the issue has been [raised](https://github.com/NixOS/nixpkgs/issues/206467#issuecomment-1355889925) that ensure-style options cause stale state, so we may do well to avoid ensure-style options in the first place, and go for a solution where the declared state is managed entirely, consistently by NixOS.
> 
> Whether _ensure_ is good enough may be subjective, so I don't think it's a deal breaker.
> 

I agree it's a bit iffy and does cause stale state under some circumstances - but what's the alternative? Short of doing some hackage such as with dumping all the existing roles/users at re-build time and comparing them to what's there (which, in turn has its own state issues), I don't really see a nicer way.

> Could you add this to the test suite? I think the docs can also be improved.

Can do.

> The role/user non-distinction should be addressed, and I think something went wrong with the explanation. Also it'd be nice to explain the effect in addition to the syntax produced.

What if I rename `ensureUsers` to `ensureRoles`, and change the new `ensureRoles` to `memberOf` or something similar?
