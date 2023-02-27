From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert systemd-coredump and polkit static GIDs
Date: Mon, 27 Feb 2023 22:53:16 +0000
Message-ID: <218365.c1447235654@nixpkgs.nixlore.dev>
In-Reply-To: <218365@nixpkgs.nixlore.dev>
References: <218365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218365#issuecomment-1447235654
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This mainly applies to databases like Postgres, where at some point, you need to bump the stateVersion to avoid a throw:

Or we force people to upgrade their postgres beforehand and if they don't they receive a throw.

> Let's unblock darwin users while this is still in discussion. Fixes #218654

Why has the darwin builder such high priority that we regularly skip review times, etc for it? That feature is not even out for one stable release yet.

Also according to the linked thread: Why does the darwin **builder** even has polkit? Isn't polkit mainly used by desktop environment? A builder shouldn't have one. Why isn't it first evaluated if polkit can easily be disabled in the darwin builder?

> I'd consider having to switch and/or manually hardcode a UID/GID
> to supress the warning friction.

Any system before we enforced isSystemUser/isNormalUser has those. The only way to solve them is to manually edit the files in ``/var/lib/nixos`` and chown the files to the new ID. That is super hacky and you should only do it if you exactly know what you are doing.
