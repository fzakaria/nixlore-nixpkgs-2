From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Expand list of supported platforms
Date: Fri, 28 Jul 2023 03:02:10 +0000
Message-ID: <143732.c1654906449@nixpkgs.nixlore.dev>
In-Reply-To: <143732@nixpkgs.nixlore.dev>
References: <143732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143732#issuecomment-1654906449
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIK Hydra only needs the doubles?

You're just starting to scratch the surface of why it's a bad idea to try to put this stuff into code.

It's one thing to write documentation that says in prose what non-developer users should expect.  It's quite another to specify that precisely enough that it can be used programmatically; it's a minefield we shouldn't step into.

> I'm not sure why lib is such a bad location for this information

Because, like I said,

> > `lib` is one of the very few interfaces that nixpkgs declares to be public and stable.

Things that turn out to be a bad idea are are easy to revert if they aren't exposed in `lib`, because *we can see all the users of that code* -- it's all in-tree.  If we have to revert changes to `lib` things are much more difficult because we can't see all the code that relies on it.

> It seems like you're worried about bikeshedding platform tiers

No.
