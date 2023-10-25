From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add ensureRoles option to ensureUsers
Date: Wed, 25 Oct 2023 15:49:35 +0000
Message-ID: <252071.c1779576842@nixpkgs.nixlore.dev>
In-Reply-To: <252071@nixpkgs.nixlore.dev>
References: <252071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252071#issuecomment-1779576842
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay I've had a look at some of the issues on master, and now I'm a bit confused (granted it is very late, so I'm looking at this through sleepy eyes).
> 
> PG15 doesn't add the `CREATE` permission on the `public` by default schema, right? That's not a role, so how would this help?
> 
> This PR adds `ensureUsers.*.ensureRoles = ["role1" "role2"]`, which expands to `GRANT role1,role2 TO user;`
> 
> (Unless you're abusing the syntax with `ensureRoles = ["CREATE"]` expanding to `GRANT CREATE TO ${user}`)?

Excellent point. I am travelling ATM, I don't have PGSQL docs but this only hints to me that ensureRoles can do more and should have a more general name?
