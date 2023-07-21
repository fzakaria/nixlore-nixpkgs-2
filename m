From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Fri, 21 Jul 2023 18:12:40 +0000
Message-ID: <237838.r1541565430@nixpkgs.nixlore.dev>
In-Reply-To: <237838@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#pullrequestreview-1541565430
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gotta say, I'm positively surprised by this considering the dangerous and imperative nature, but this looks pretty good actually. There are still a few remarks I'd like to see addressed, though.

> because they are not really declarative but convergent

I'm wondering if we should reflect that in the option naming, e.g. `runMigrationFrom =` (naming is hard, I know).
Because then we'd explicitly state that code is deployed to attempt a migration before starting the service, but we don't declare a migration to happen (which - well - doesn't work).

It's mostly a naming thing, but @RaitoBezarius has a point here, I usually don't trust options that appear to be declarative even though they aren't/can't (another example would be `ensureUsers`).
