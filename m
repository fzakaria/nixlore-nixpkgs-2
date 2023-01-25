From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: systemdSupport: use lib.meta.availableOn
Date: Wed, 25 Jan 2023 13:00:41 +0000
Message-ID: <192197.c1403571073@nixpkgs.nixlore.dev>
In-Reply-To: <192197@nixpkgs.nixlore.dev>
References: <192197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192197#issuecomment-1403571073
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about the stuff in `lib.systems.inspect.predicates`? Do they all map to `patterns` cleanly?

Yes; in fact the predicate functions are generated *from* the patterns.

Except for `isStatic`.  It's the oddball.

Mainly because it's the only part of a `hostPlatform` that isn't determined by the `gnu-config` tuple (e.g. `x86_64-unknown-linux-gnu`).
