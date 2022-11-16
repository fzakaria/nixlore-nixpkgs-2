From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Wed, 16 Nov 2022 19:36:42 +0000
Message-ID: <199599.c1317568940@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1317568940
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that we don't need to parse elf at all: we can simply append a string
and then append its length (and then start by reading the length).

I don't really understand the precise requirement of "being able to rebuild
nixos workout network access" and I expect that random other changes could
break it without anyone realizing. I would like us to at the very least
have a description of what is the property we want to preserve (and at best
tests that check that property) before we do things whose only goal is to
preserve that property.

Jörg Thalheim ***@***.***> schrieb am Mi., 16. Nov. 2022,
20:14:

> The only issue is that this is backwards-incompatible since it was not
> needed before. But maybe we can make it so it always is readable.
>
> Well, the wrappers are buit from a public source so not supposed to be
> secret, and «make them readable» happens at the same time as new wrapper
> gets used, so each generation will always have these things in a compatible
> way?
>
> Yeah I was not worried about leaking secrets here, but more about people
> using different options for the permissions option of the wrapper, but I
> got this fixed now as well.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1317541258>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AALHHI3RYU3UCUOWHZEIUYDWIUXDFANCNFSM6AAAAAARXUWF4M>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
