From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZFS: expand on boot
Date: Tue, 24 Aug 2021 18:25:29 +0000
Message-ID: <135568.rc695097301@nixpkgs.nixlore.dev>
In-Reply-To: <135568.rc695091144@nixpkgs.nixlore.dev>
References: <135568@nixpkgs.nixlore.dev> <135568.rc695091144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135568#discussion_r695097301
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -327,6 +327,16 @@ in
> [...]
>  
> +    services.zfs.expandOnBoot = mkOption {
> +      type = types.either types.bool (types.listOf types.str);
> +      default = false;
> +      example = [ "tank" "data" ];
> +      description = ''
> +        After importing, expand each device in the specified pools. If `true`, all
> +        devices of all pools will be expanded.

Though I feel like `nullOr (listOf str)` is easier to reason about, since it collapses two states (both `false` and `[]` for no autoexpanding) into just one (`[]`)
