From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: dynamic inotify watches or higher defaults
Date: Wed, 23 Jun 2021 18:07:42 +0000
Message-ID: <126777.c867050487@nixpkgs.nixlore.dev>
In-Reply-To: <126777@nixpkgs.nixlore.dev>
References: <126777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126777#issuecomment-867050487
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Okay, do you know what harm it would do do raise that limit unconditionally?
> 
> I don't for sure, but I assume that it's an int value, so it cannot receive more than MAX_INT.

That’s not what I meant. I was wondering why we only do the override from 5.12 and newer.

But since then I think I understood it. I suggest adding a comment of the form:
`From version 5.12 inotify watches count against a RAM resource limit, so it’s safe to increase this limit to the maximum`
(If this is factually correct.)

> > And related: Back porting a new default is one thing, but are we sure it’s a good idea to override an existing default for current and future kernels?
> 
> This was inspired by how it was argued in the related issue: #36214, seems to be a requirement for [docker](https://github.com/NixOS/nixpkgs/pull/112472) or rather: in general name-spacing. I innocently _assume_ because of those namespaces actually count towards this maximum.
> 
> Since this is a maximum boundary and implemented as a default, it is in any case as close to a pareto-improvement as we can get (doesn't do harm to anybody, but good to many). The maximum is only hit, if you _actually_ use it.

Well the resulting harm would be if the user creates a resource exhaustion they don‘t want. So this wouldn‘t be a "pareto-improvement". The kernel has these limits for a reason. But if my phrasing above is correct, it’s fine to raise it.
