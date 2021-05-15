From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: 0.24.0 -> 0.25.0
Date: Sat, 15 May 2021 14:15:28 +0000
Message-ID: <122770.c841665552@nixpkgs.nixlore.dev>
In-Reply-To: <122770@nixpkgs.nixlore.dev>
References: <122770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122770#issuecomment-841665552
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * The Makefile was hidden after the v0.25 release, to indicate that we [should not use it](https://gitlab.com/sequoia-pgp/sequoia/-/commit/58025f5a0390c137fe972d2940c4bea1941ab055), and instead use Cargo directly. I think this should simplify the expression too.
> 
> * The manpages for `sq` are [there](https://gitlab.com/sequoia-pgp/sequoia/-/tree/sq/v0.25.0/sq/man-sq) but the Makefile simply doesn't install them. It could be nice to have them. I'm not sure what's the difference between the `man-sq`, `man-sq-net`, `man-sq-autocrypt`, and `man-sq-net-autocrypt` directories are.

It's sad they stopped using the makefile for installing the man pages, but I think there are still some other files that get installed if the makefile is used, for example:

https://gitlab.com/sequoia-pgp/sequoia/-/blob/sq/v0.25.0/sq/Makefile#L27

So I'd vote for keep using the Makefile, with `ln -s .Makefile Makefile` in `preConfigure`.

EDIT: There are also python related files that I think only the Makefile installs.
