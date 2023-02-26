From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert systemd-coredump and polkit static GIDs
Date: Sun, 26 Feb 2023 16:13:51 +0000
Message-ID: <218365.c1445399597@nixpkgs.nixlore.dev>
In-Reply-To: <218365@nixpkgs.nixlore.dev>
References: <218365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218365#issuecomment-1445399597
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure this is the right motivation. Bumping stateVersion is not something people should ever need to be doing, and in many cases, the state migrations that would have needed to be done manually are not even documented.

@flokli Is this directed towards my motivation?

This mainly applies to databases like Postgres, where at some point, you need to bump the stateVersion to avoid a throw: https://github.com/NixOS/nixpkgs/blob/74ad6d1a25cf41398ac42a31da5308f6228dbf28/nixos/modules/services/databases/postgresql.nix#L446-L450

Not really sure how else we should handle this, if not a revert.
