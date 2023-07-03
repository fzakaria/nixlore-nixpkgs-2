From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitrs: init at 0.3.6
Date: Mon, 03 Jul 2023 14:49:39 +0000
Message-ID: <241290.c1618515162@nixpkgs.nixlore.dev>
In-Reply-To: <241290@nixpkgs.nixlore.dev>
References: <241290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241290#issuecomment-1618515162
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @emilylange sorry, I have no idea what happened in #238858. I just tried rebasing and it appeared that there were merge conflicts in the history or something.

Yeah, it looks like you messed up that rebase.
Which then pinged a lot of Code Owners (a GitHub feature, which, while not strictly buggy, is certainly unwanted in such cases).
Happens quite a lot in nixpkgs, unfortunately.
Someone with committing rights then usually [locks the PR](https://github.com/NixOS/nixpkgs/pull/238858#event-9709769694), e.g.

> dasJ locked as too heated and limited conversation to collaborators

That's just to prevent any further interaction/comments on that PR, as each comment would yet another notification for all pinged (review requested) users.

No worries :)

> I didn't realize order mattered!

The nix language does not care about order.
But keeping `src` and e.g. `cargoHash` (or some other hash) below is more common in nixpkgs.
Mostly depends on who reviews your change :p

Should probably be documented somewhere, but oh well...

We are, however, working on an automatic formatter (and rules) for all of nixpkgs.
In case you are curious: https://github.com/NixOS/rfcs/pull/101

> @emilylange sorry I didn't realize you marked this as draft again. Can you explain why?

It's a precaution, that if a rebase goes sideways again, we won't ping code owners again.
PRs marked as draft only preview who would get pinged.

That's usually very helpful :)
