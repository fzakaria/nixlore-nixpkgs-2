From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add ensureRoles option to ensureUsers
Date: Mon, 23 Oct 2023 21:02:36 +0000
Message-ID: <252071.c1776016327@nixpkgs.nixlore.dev>
In-Reply-To: <252071@nixpkgs.nixlore.dev>
References: <252071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252071#issuecomment-1776016327
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @roberth's suggestion about a state management solution in the longterm, however
* `ensureUsers` is broken for quite a bunch of services apparently on master
* a new NixOS release is knocking on the door

so we'll need a solution.

Unless we go for a full revert this is IMHO the most reasonable solution[1] as it doesn't expand on the problematic `ensure*` approach.

> I think I prefer ensureUsers and ensureRoles separated, DBA PGSQL people knows what it means and how it differs, also it's synced with upstream docs.

Just to be clear, you mean the way it's currently implemented in this PR, correct? If yes, I agree.

Inventing our own names means that everyone has to map the NixOS names onto the Postgres names when reading upstream docs and that seems like a very bad idea. And `roles` is the correct term for what we want to do now. Finally, I wouldn't want to bikeshed `ensureUsers` and block this PR on that now (and in the future the time is probably better invested into alternatives).


[1] Though an even simpler solution would be to unconditionally add the CREATE permission to restore the pre-15 behavior.
