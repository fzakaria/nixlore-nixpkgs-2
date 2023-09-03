From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add ensureRoles option to ensureUsers
Date: Sun, 03 Sep 2023 14:31:49 +0000
Message-ID: <252071.c1704321343@nixpkgs.nixlore.dev>
In-Reply-To: <252071@nixpkgs.nixlore.dev>
References: <252071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252071#issuecomment-1704321343
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some options:

Broadly the choice seems to be between just "role", "group" and "member".
- role is not very descriptive
- group seems to suggest an entity more than a relation between entities. It could be defined as a set of memberships, but it represents the inverse relation. I think we want to declare at the member which groups it is part of rather than declare at the group which members it has.
- memberOf or membership don't suffer from this, so I think they're most appropriate. Maybe of the two, `memberships` is preferable because it's plural and the value is a list.

I think it'd be good to highlight that we're still only ever adding to the memberships, by repeating `ensure`. How about `ensureMemberships`?
Just `memberships` may suggest that we are _ensuring_ that a role exists, but with an _exact_ set of memberships.
I *think* most `ensureUsers.<name>.<attr>` `attr`s intentionally have an `ensure` prefix for this reason, although I doubt that `ensureClauses` needs it.
