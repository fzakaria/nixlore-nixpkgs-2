From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: rename examples.nix to all.nix, include alias
Date: Mon, 30 May 2022 17:50:02 +0000
Message-ID: <175341.rc885011746@nixpkgs.nixlore.dev>
In-Reply-To: <175341.rc884945029@nixpkgs.nixlore.dev>
References: <175341@nixpkgs.nixlore.dev> <175341.rc884945029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175341#discussion_r885011746
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/all.nix b/lib/systems/all.nix
> @@ -0,0 +1,336 @@
> +# These can be passed to nixpkgs as either the `localSystem` or

> Why plural _"PRs"_? Better to do it in one swoop to avoid more new references being added.

Okay!

> Did you mean `trace` instead of `throw`?

Ah, I was wondering how to have nixpkgs print a "warning".  I assumed `trace` was supposed to be for debugging only.  If it is okay to commit expressions that use it to print warnings, then I would like to add that as an *additional* step:

At some point in the future I would like to gradually migrate towards removing the alias, in steps:

1. merge this commit
2. replace the examples.nix alias with a trace
3. replace the trace with a throw
4. drop examples.nix entirely

...with no more than one step taken in each twice-per-year release.

I have edited the topmost comment to reflect this.
