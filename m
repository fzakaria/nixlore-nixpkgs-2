From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Tue, 18 Jul 2023 19:37:16 +0000
Message-ID: <237439.c1640891925@nixpkgs.nixlore.dev>
In-Reply-To: <237439@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#issuecomment-1640891925
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@piegamesde 

> You've been understood, but this does not negate the point about additional maintenance cost of your proposal compared to this one.

True.

> You've done some napkin calculations based on assumptions which are hard to verify from the outside. Besides, I wouldn't trust any numbers without benchmarks anyways.

I and @danbst did benchmark #50643, and @danbst did even benchmark various hypothetical implementations, see https://github.com/NixOS/nixpkgs/pull/50643#issuecomment-457202241

To quote from there:

> So, the result for 40000 packages:
> 
>     * original runtime is 0.168197s, oxij's list is 0.144745s, index version is 0.08515s
> 
>     * original has 96 bytes per package, oxij's list has 416, index has 96
> 
>     * original has 1,7M on disk, oxij's has 927K, index has 498K

And I'm saying we should adopt something like the "index" version from there here. The difference in real terms is significant even for such a small change as offloading `callPackage` calls. This doesn't. And actually _adds_ computation compared to `all-packages.nix`.

But this is easier to maintain, true.
