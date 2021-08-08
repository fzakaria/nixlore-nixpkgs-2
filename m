From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Don't default to nogroup for the primary group of users.
Date: Sun, 08 Aug 2021 18:19:28 +0000
Message-ID: <133166.rc684810965@nixpkgs.nixlore.dev>
In-Reply-To: <133166.rc684810204@nixpkgs.nixlore.dev>
References: <133166@nixpkgs.nixlore.dev> <133166.rc684810204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133166#discussion_r684810965
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -402,14 +402,14 @@ in
>        fourstore = 42;
>        fourstorehttp = 43;
>        virtuoso = 44;
> -      #rtkit = 45; # unused
> +      rtkit = 45;

because currently, user `rtkit` has a static uid and group `nogroup`. The static uid is there so that files created by this daemon have a constant numerical owner, so the group `rtkit` I create in this PR must also have a static gid.

It might be the case that neither the user nor the group need a static id at all, but I think this is out of scope of the PR.
