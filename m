From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: failing upgrade from 22.0.0.11 to 22.1.0.1: Updates between multiple major versions and downgrades are unsupported
Date: Fri, 27 Aug 2021 17:20:13 +0000
Message-ID: <135544.c907354788@nixpkgs.nixlore.dev>
In-Reply-To: <135544@nixpkgs.nixlore.dev>
References: <135544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135544#issuecomment-907354788
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, first of all, I tried to reproduce the problem with your config (by using it and setting `maintenance` to `false` before applying it to a freshly deployed Nextcloud 22.0 in a nixos-container) and I **cannot** reproduce the issue.

Also, another thing, what was the initial version of Nextcloud you deployed? And do you have any "exotic" apps (or plugins or whatever) installed?

And, can you please stop quoting entire code-parts, I have to admit that this makes reading your comments way harder :) 

> I made a copy of the original database (pgsql) via CREATE DATABASE cloudswcloud2 WITH TEMPLATE cloudswcloud OWNER cloudswcloud;

Please retry with **fresh** database as well. We want to rule out state corruptions and this is another source for it. I mean, I won't be able to reproduce this with a problematic, existing database :) 

If you cannot trigger the issue then, I guess this is some state-corruption and thus an upstream issue. We can still try the following things on affected instances though:

* the `var_dump`-approach I suggested
* e.g. `nextcloud-occ maintenance:repair -vvv` (perhaps with even more options that may seem helpful to you)

If none of the above helps, I'd advice to set up a new instance (I mean, Nextcloud heavily relies on state and even though we've worked hard on making updates as smooth as possible, these kind of issues won't be really solvable on a distro-level then): instructions on how to do this can be found at e.g. https://docs.nextcloud.com/server/latest/admin_manual/maintenance/migrating.html
