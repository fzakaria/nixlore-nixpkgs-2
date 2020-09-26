From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: Allow impure cache.
Date: Sat, 26 Sep 2020 10:01:33 +0000
Message-ID: <98813.c699473359@nixpkgs.nixlore.dev>
In-Reply-To: <98813@nixpkgs.nixlore.dev>
References: <98813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98813#issuecomment-699473359
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'll finally work on a comparison blog post for all those
approaches that I used in the past. There are always a few trade offs to
make.

On Sat, Sep 26, 2020, 11:08 Daniël de Kok <notifications@github.com> wrote:

> The author should look at naersk https://github.com/nmattia/naersk as
> that does a two stage compilation. One for the dependencies and another for
> your crate.
>
> naerks is nice too, but the caveat is that all the dependencies are
> recompiled when Cargo.lock is modified. My experience is that even with
> modest projects using the async ecosystem (lots of dependencies), this
> generally leads to ~8 minute rebuilds on GitHub actions. For an early-stage
> project with quickly-changing dependencies I quickly burned through my GH
> Actions minutes in a few days ;).
>
> So I guess it depends a bit on your CI capacity and how often you expect
> to make changes that affect Cargo.lock.
>
> (Yes, I should get an enterprise plan or use my GH Actions runner ;).)
>
> —
> You are receiving this because your review was requested.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/98813#issuecomment-699465933>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAE365A5FKV4ZIBG7LWPCBLSHWVRJANCNFSM4R2QOSEQ>
> .
>
