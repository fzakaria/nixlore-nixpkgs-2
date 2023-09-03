From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add ensureRoles option to ensureUsers
Date: Sun, 03 Sep 2023 13:10:16 +0000
Message-ID: <252071.c1704302530@nixpkgs.nixlore.dev>
In-Reply-To: <252071@nixpkgs.nixlore.dev>
References: <252071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252071#issuecomment-1704302530
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What if I rename `ensureUsers` to `ensureRoles`

We should stick to upstream terminology, so I'd be in favor of such a change.

> and change the new `ensureRoles` to `memberOf` or something similar?

When I scanned the docs for this feature, there wasn't a term that jumped out, to name this relation, but I'm sure they've named it somewhere. Ideally we use a name they already use, even if the name isn't documented (and not terrible, because then they might change it or document it differently later). Maybe it shows in postgres' internal schema; something like `pg_roles` or whatever the table is named.

> we (NixOS) explicitly create a database (e.g. `nixos`) and store current state there. Then at activation-time, we simply compare against that. That's probably outside the scope of this PR though.

Yeah, I think it should look like that, although we could possibly improve it by taking it in either of two directions:
 - Use a file so that we can work towards a reusable framework for managing the state that is needed for declarative removals - reusable outside the context of postgres. We'd have infrastructure for doing similar things with any other kind of service, including things like NixOS mutable users (already implemented correctly - probably not worth refactoring, but I'm sure we can still apply the framework to other areas that aren't database servers).
 - Turn this into a postgres admin tool that is reusable outside the context of NixOS, and can be applied to any database; not just a local one. This also helps NixOS, for example when users need to scale their service and move the database out of the app server into a different server or managed db. Ideally this tool already exists and we just translate/automate it in NixOS.
