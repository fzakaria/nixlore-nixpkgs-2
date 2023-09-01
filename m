From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add ensureRoles option to ensureUsers
Date: Fri, 01 Sep 2023 19:48:23 +0000
Message-ID: <252071.c1703249659@nixpkgs.nixlore.dev>
In-Reply-To: <252071@nixpkgs.nixlore.dev>
References: <252071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252071#issuecomment-1703249659
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd personally be a bit apprehensive about potentially deleting database state without user interaction.

For an _ensure_ option, I wholeheartedly agree, but the issue has been [raised](https://github.com/NixOS/nixpkgs/issues/206467#issuecomment-1355889925) that ensure-style options cause stale state, so we may do well to avoid ensure-style options in the first place, and go for a solution where the declared state is managed entirely, consistently by NixOS.

Whether _ensure_ is good enough may be subjective, so I don't think it's a deal breaker.

Could you add this to the test suite?
I think the docs can also be improved. The role/user non-distinction should be addressed, and I think something went wrong with the explanation. Also it'd be nice to explain the effect in addition to the syntax produced.
