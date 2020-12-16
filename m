From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: createHome: Ensure HOME permissions, fix description
Date: Wed, 16 Dec 2020 16:07:39 +0000
Message-ID: <106995.c746546892@nixpkgs.nixlore.dev>
In-Reply-To: <106995@nixpkgs.nixlore.dev>
References: <106995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106995#issuecomment-746546892
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

----- Forwarded message from Klemens Nanni <klemens@posteo.de> -----
> ----- Forwarded message from Aaron Andersen <notifications@github.com> -----
> I understand that I could manually create accounts, but I'm not interested in that. I'm interested in running NixOS with `users.mutableUsers = false;` and **choosing** what permissions I want on my home directories.

I'm running with `mutableUsers = false' *and* `creatHome = true' as well,
and yet I am able to change home directory permissions without NixOS
noticing it.

I consider this an implementation bug in nixpkgs, the fact that it matches
your desired use case therefore seems to be a concidence.

> To clarify - I like `0700` as a default, but I would like the option to choose (and in some cases I *need* the option to choose).

Feel free to implement such option, it should be straight forward and go as
its own patch on top of my changes.

Personally, I am not interested in adding a `mode' option.

Since you like even stricter default permissions, my patch should go inline
with your intentions as is, then.

Assuming this is a possible way to go, you'd simply have to set
`createHome = false' after my change has been merged until you write yours.

----- End forwarded message -----
