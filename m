From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: support cross-compilation
Date: Tue, 07 Dec 2021 18:14:38 +0000
Message-ID: <148618.c988159931@nixpkgs.nixlore.dev>
In-Reply-To: <148618@nixpkgs.nixlore.dev>
References: <148618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148618#issuecomment-988159931
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favor of making gobject-introspection work. I'm not in favor of emulation. If you want to emulate you can already use qemu-user to emulate a different target. That works already if you like to go that route.

I'm also not a big fan of disabling introspection everywhere, but I don't really know where to start on dissecting gobject-introspection to make this work _properly_. Disabling introspection is a way to get further without blocking everything on gobject-introspection, so that's what I'm doing.

Of course, some projects have a hard dependency on gobject-introspection, so there will be a point where it's inevitable to get that working.

I'm mainly trying to get as far as possible while avoiding the biggest / hardest blockers, since to me it makes more sense for me to push forward than to block for months on one thing. I like to tackle the small issues more than to tackle the large issues.

We could take that patch downstream, but we do need someone taking responsibility of maintenance, even if it's 'not that big'. I may look into it one day, but I'm not (yet) up for the challenge of getting that to work. Note that just having that patch does not make it magically work, it also needs work in nixpkgs to work properly, have correct setup hooks where needed etc.

However, I'm open for a discussion. It's probably best to have that at 88222.
