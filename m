From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add ensureRoles option to ensureUsers
Date: Fri, 01 Sep 2023 14:40:38 +0000
Message-ID: <252071.c1702863382@nixpkgs.nixlore.dev>
In-Reply-To: <252071@nixpkgs.nixlore.dev>
References: <252071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252071#issuecomment-1702863382
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Aren't users and roles the same thing in postgres?

Yes, I believe the `USER` syntax is only provided for compatibility. I didn't want to change the existing module too heavily.

> * Is this a declarative relation, or an imperative operation that copies permissions? In the latter case, we can't make a declarative option for it.

Kind of? No permissions are copied per se, it's just effectively saying "this user/role inherits everything of this other role". 

> * It should remove declaratively specified roles when they are removed from the configuration. This implies extra state, that would best be tracked on the NixOS host or in the database. See also the discussion at...

It's the same deal for `ensureUsers` - users aren't deleted from the DB when they're removed from the NixOS config.
I'd personally be a bit apprehensive about potentially deleting database state without user interaction.

> * ... possible duplicate:
