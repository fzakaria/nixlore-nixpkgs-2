From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: pass always -B and -L together to avoid mixing parts of libc
Date: Thu, 17 Feb 2022 07:34:02 +0000
Message-ID: <158047.c1042653188@nixpkgs.nixlore.dev>
In-Reply-To: <158047@nixpkgs.nixlore.dev>
References: <158047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158047#issuecomment-1042653188
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trofi @lovesegfault If you have the cycles to spare, I would _really, deeply_ appreciate instead making the bootstrap tools not throw everything together, in combined bin / inc / lib dirs. If we organized it like a little mini Nix store, with a separate dirs per each item, we would flat out avoid sketchy ordering problems altogether, and it would better line up with the other bootstrapping we do.
> 
> This would also pave the way for both of
> 
>     * [Stdenv setup: Process dependencies before dependents #31414](https://github.com/NixOS/nixpkgs/pull/31414)
> 
>     * [WIP: GCC with separated runtime libraries #132343](https://github.com/NixOS/nixpkgs/pull/132343)
> 
>     * More generally making the native bootstrapping follow the cross patterns and be more "automatic"
> 
> 
> especially the former, which failed precisely because of these sorts of issues!
> 
> I have been meaning to do this for years, but never found the time. It would be a game changer to see this first step done!

I agree it would help. I'd like to look at it longer term as well. I have a few questions:

1. Is this change blocking the other efforts or or has a potential of causing subtle problems? I'd like to get it merged :)
2. Is bootstrap from FHS system somewhat supported by nixpkgs? I think we would need to deal with the `-B`/`-L` ordering for that case as well.
