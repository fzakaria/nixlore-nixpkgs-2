From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.allUnique: init
Date: Mon, 24 Jul 2023 22:47:37 +0000
Message-ID: <239722.c1648725661@nixpkgs.nixlore.dev>
In-Reply-To: <239722@nixpkgs.nixlore.dev>
References: <239722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239722#issuecomment-1648725661
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea, how about:

* `lib.lists.sortUnique :: [ a ] -> [ a ]`: fast but doesn't work on items that aren't comparable

* `lib.lists.sortAllUnique :: [ a ] -> bool`: fast but doesn't work on items that aren't comparable

This indicates that "It first sorts it, then does makes elements unique".

Although then we run into another inconsistency: `lib.sort :: (a -> a -> Bool) -> [ a ] -> [ a ]`. I think it would make sense to rename `lib.sort` to `lib.sortBy` though, so that `lib.sort` could be used for the version using `lessThan` by default. This could be a future change.

So, I think `sort[All]Unique` would still be fine.
