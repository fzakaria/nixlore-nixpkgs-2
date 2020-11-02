From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapQtAppsHook broken on macOS
Date: Mon, 02 Nov 2020 08:33:43 +0000
Message-ID: <102044.c720322442@nixpkgs.nixlore.dev>
In-Reply-To: <102044@nixpkgs.nixlore.dev>
References: <102044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102044#issuecomment-720322442
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so either the commit i pointed to is responsible for this, or
sometime since then patcheld got removed from darwin stdenv or at least the
builder.

On Mon, 2 Nov 2020, 09:24 hannesweisbach, <notifications@github.com> wrote:

> Is patchelf not part of the stdenv for Darwin? Could you run
>
> $ nix-shell --pure -p --run patchelf
>
> Yes, sure:
>
> % nix-shell --pure -p --run patchelf
> /private/var/folders/gy/ngbl8v6s24gb86kc6lbjg9rr0000gn/T/nix-shell-30699-0/rc: line 1: patchelf: command not found
>
> This must have been broken for over a year then, when c6d516d
> <https://github.com/NixOS/nixpkgs/commit/c6d516dfc49c1d84ef03605e0d2b8aa3ea8ae431>
> as part of #68513 <https://github.com/NixOS/nixpkgs/pull/68513> was
> merged.
>
> Hm, did I f*** something up?
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/102044#issuecomment-720317651>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAQHZ33MY33JYL7EOFJM4WTSNZUDPANCNFSM4TDW5DPQ>
> .
>
