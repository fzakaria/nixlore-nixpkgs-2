From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZFS: expand on boot
Date: Tue, 24 Aug 2021 18:16:29 +0000
Message-ID: <135568.rc695091144@nixpkgs.nixlore.dev>
In-Reply-To: <135568.patch.4bb4bcc30c7f@nixpkgs.nixlore.dev>
References: <135568@nixpkgs.nixlore.dev> <135568.patch.4bb4bcc30c7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135568#discussion_r695091144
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

I'm not a big fan of this type, but the only alternative I can think of is `nullOr (listOf str)`, where `null` indicates all devices, and an empty list is the default for no devices. But that's not much better.

I think this is probably fine like this.
