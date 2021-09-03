From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Don't default to nogroup for the primary group of users.
Date: Fri, 03 Sep 2021 19:46:04 +0000
Message-ID: <133166.rc702127880@nixpkgs.nixlore.dev>
In-Reply-To: <133166.rc702126382@nixpkgs.nixlore.dev>
References: <133166@nixpkgs.nixlore.dev> <133166.rc702126382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133166#discussion_r702127880
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/rtkit.nix b/nixos/modules/security/rtkit.nix
> @@ -35,9 +35,12 @@ with lib;
> [...]
>      users.users.rtkit =
> -      { uid = config.ids.uids.rtkit;
> +      {
> +        uid = config.ids.uids.rtkit;
> +        group = "rtkit";
>          description = "RealtimeKit daemon";
>        };
> +    users.groups.rtkit.gid = config.ids.gids.rtkit;

ok but then I should also remove the static uid
