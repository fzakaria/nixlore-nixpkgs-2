From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZFS: expand on boot
Date: Tue, 24 Aug 2021 18:22:57 +0000
Message-ID: <135568.rc695095567@nixpkgs.nixlore.dev>
In-Reply-To: <135568.patch.4bb4bcc30c7f@nixpkgs.nixlore.dev>
References: <135568@nixpkgs.nixlore.dev> <135568.patch.4bb4bcc30c7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135568#discussion_r695095567
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -609,6 +620,90 @@ in
> [...]
> +          # which enumerates all of the pools to expand.
> +          # If the `pools` option is `true`, we want to dynamically
> +          # expand every pool. Otherwise we want to enumerate
> +          # just the specifically provided list of pools.
> +          poolListProvider = if cfgExpandOnBoot == true
> +            then "$(zpool list -H | awk '{print $1}')"
> +            else if cfgExpandOnBoot == false
> +            then "$(:)" # Produces zero iterations

No need to guard against this being `false`, since this part is already only included if `!= false`.
