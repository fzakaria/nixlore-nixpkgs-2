From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] services.postgresql: Allow configuration of user roles in ensureUser
Date: Fri, 25 Nov 2022 11:56:27 +0000
Message-ID: <200724.c1327386176@nixpkgs.nixlore.dev>
In-Reply-To: <200724@nixpkgs.nixlore.dev>
References: <200724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200724#issuecomment-1327386176
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> move all these ensure options into a separate module (accessible under e.g. `services.postgresql.provision` to follow what Grafana does).

Sounds ok to me, though I wouldn't rush it because it seems that we need to solve some declarativeness problems that need interface changes. It'd be nicer for users to do one migration than to do a rename and then a migration. Also if we rename options first, then options with the old semantics may collide with the names we want to use after making things more declarative.

> That way it would be clearer that this is something extra.

Moving it to a separate module isn't trivial, because it needs to run as part of `postStart`, which isn't something that the postgres module exposes for extension. I suppose it could, or perhaps it's ok for other modules to add extra definitions to the `ExecStartPost`? Though I think not, because it's not a great idea to make assumptions about the ordering of those lines.
I'd be slightly more at ease doing those things after something like https://github.com/NixOS/nixpkgs/issues/154123, although that doesn't implement an explicit ordering relation between scripts either.
For now it's definitely easier to have the script in a single place, rather than broken up into modules.
