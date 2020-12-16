From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: createHome: Ensure HOME permissions, fix description
Date: Wed, 16 Dec 2020 17:35:03 +0000
Message-ID: <106995.c746694832@nixpkgs.nixlore.dev>
In-Reply-To: <106995@nixpkgs.nixlore.dev>
References: <106995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106995#issuecomment-746694832
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

----- Forwarded message from Klemens Nanni <klemens@posteo.de> -----

> ----- Forwarded message from Aaron Andersen <notifications@github.com> -----
>
> @aanderse approved this pull request.
>
> After reviewing and considering this PR a bit more I have decided I'm incorrect and this change is good in my opinion :+1: This change **does** allow declarative, flexible, user creation when combined with `tmpfiles`:
> ```
> users.users.foo = {
>   isNormalUser = false;
>   createHome = false;
> };
> 
> systemd.tmpfiles.rules = [
>   "d ${config.users.users.foo} 0750 foo users"
> ];
> ```
> ----- End forwarded message -----

Cool if that works for you, although it comes off as a hack to me: now two
components race for or at least manage both ownership and mode of the home
directory.

Misconfiguration of the tmpfiles.d(5) line cloud lead to time based cleanup
of the home directory!

----- End forwarded message -----
