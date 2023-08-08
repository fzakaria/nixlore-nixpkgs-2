From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.systems.examples: use four component triples for embedded
Date: Tue, 08 Aug 2023 00:13:48 +0000
Message-ID: <247490.c1668731124@nixpkgs.nixlore.dev>
In-Reply-To: <247490@nixpkgs.nixlore.dev>
References: <247490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247490#issuecomment-1668731124
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `arm-trusted-firmware`

…is fixed. The problem there was arguably a packaging bug, the expression neglected to pass the compiler name along via `M0_CROSS_COMPILE` (which is not very discoverable, granted). Seems like arm is also not too strict about the name :)

> breaking change

Yes, a release notes entry doesn't hurt—I'll write one.

> poor engineering

No amount of engineering can solve a fundamentally unsolvable problem.

> Every valid 3-triple canonicalizes to exactly one canonical triple.

Firstly, this would require gnu-config as the absolute source of true, but even then it is not true, as the canonicalization changes over time. We already have to support triples that are not accepted by gnu-config and there is no telling how and if they are going to integrate them.

To my earlier point…

> Also `targetPrefix` and `${platform.config}-` don't have to be the same, so a precompiled toolchain should by and large still work (or could be easily adapted).

… I can also add that autotools actively discourages using the triple for any kind of configure tasks, recommending compilation probes instead (which are more reliable). The kind of wildcard matching they say you can do in a pinch would in most cases not catch the difference between `arm-none-eabi` and `arm-unknown-none-eabi`—because it is unreliable and ambiguous stuff to begin with. I guess it's most important role is to determine whether we are cross compiling in configure scripts (which is kind of bad for nixpkgs).
