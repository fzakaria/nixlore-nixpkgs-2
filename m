From: "FrancescoSpena" <FrancescoSpena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: please add package for gnu/stubs-32.h
Date: Wed, 09 Mar 2022 22:49:48 +0000
Message-ID: <163376.c1063458526@nixpkgs.nixlore.dev>
In-Reply-To: <163376@nixpkgs.nixlore.dev>
References: <163376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163376#issuecomment-1063458526
X-GitHub-Login: FrancescoSpena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, this is true but I need to fill in gcc and with option -m32 otherwise
the program goes into seg fault because i use in the file assembly of the
instructions that are compatible with 32-bit only.

I don't know if you can help me understand how to compile in 32-bit
without the site giving me errors of libraries not included.

Il giorno mer 9 mar 2022 alle ore 23:39 hqurve ***@***.***>
ha scritto:

> How did you install it?
>
> Loading it in a shell works just fine. If I have a file a.c
>
> #include <gnu/stubs-32.h>
>
>
>
> int main(){
>
> }
>
>
> and then
>
> ❯ nix-shell -p gcc glibc_multi
>
> ❯ gcc a.c
>
> ❯
>
>
>
>
> however, if i just load gcc
>
>
>
> ❯ nix-shell -p gcc
>
>
>
> ❯ gcc a.c
>
> a.c:1:10: fatal error: gnu/stubs-32.h: No such file or directory
>
>     1 | #include <gnu/stubs-32.h>
>
>       |          ^~~~~~~~~~~~~~~~
>
> compilation terminated.
>
> ❯
>
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/163376#issuecomment-1063450754>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AWJHX7CXLK4FIBQYVG4PFJLU7ESCJANCNFSM5QHO3GYA>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
