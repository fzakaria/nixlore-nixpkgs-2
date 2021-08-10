From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Don't default to nogroup for the primary group of users.
Date: Tue, 10 Aug 2021 11:09:20 +0000
Message-ID: <133166.rc685918998@nixpkgs.nixlore.dev>
In-Reply-To: <133166.rc684810204@nixpkgs.nixlore.dev>
References: <133166@nixpkgs.nixlore.dev> <133166.rc684810204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133166#discussion_r685918998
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

we fix uids because filesystems retain ownership by uid, not user name (as attested by the header of ids.nix, which mentions services with many files). This rationale applies equally to group ownership.
