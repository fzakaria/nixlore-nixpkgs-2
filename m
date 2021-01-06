From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage layers are 2x too big
Date: Wed, 06 Jan 2021 01:53:14 +0000
Message-ID: <94636.c755024351@nixpkgs.nixlore.dev>
In-Reply-To: <94636@nixpkgs.nixlore.dev>
References: <94636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94636#issuecomment-755024351
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just briefy looking at the issue, Here is what I currently am thinking:

* Most of the "added points" you mentioned are mostly solved by `buildLayeredImage` (and `streamLayeredImage`). However there are still reasons to use `buildImage`, the first thing that comes to my mind is that `buildLayeredImage` does not support `runAsRoot`-like functionality.

> I wonder if #108416 helps out here too..

`streamLayeredImage` and `buildImage` has almost completely separate codepaths, so it's unlikely it _easily_ helps out here.

> Is someone actively working on this?

I am not actively working on this, but I do not know if someone else is.

> This requires some major refactoring of buildImage.

I am not sure, but I'll assume that it is true for the rest of the comment. If there is an easy fix for the current implementation we should try it first.

> I'm willing, if not able, to help.

I, for one, think it would be valuable to try to unify the codepaths of `buildImage` and `buildLayeredImage`. To me, ideally `buildImage` would just be a specialized version of `buildLayeredImage` where `maxLayers = 1`. However, that requires adding the missing functionality to `streamLayaredImage` and investigate where it diverges. If you decide to go down to this route, I'd be willing to help as much as I can around how `streamLayeredImage` works.

I guess another approach would be to just refactor `buidlImage` separately to first fix the issue, and possibly refactor the shortcomings you mentioned. But I am wary of maintaining the two separate implementations of what essentially the same thing.

@roberth What do you think?
