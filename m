From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: introduce option to control hibernation
Date: Mon, 27 Nov 2023 22:31:08 +0000
Message-ID: <171680.rc1406842146@nixpkgs.nixlore.dev>
In-Reply-To: <171680.rc1012119837@nixpkgs.nixlore.dev>
References: <171680@nixpkgs.nixlore.dev> <171680.rc1012119837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171680#discussion_r1406842146
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -498,6 +507,10 @@ in
>  
>        boot = {
>          kernelModules = [ "zfs" ];
> +        # https://github.com/openzfs/zfs/issues/260
> +        # https://github.com/openzfs/zfs/issues/12842
> +        # https://github.com/NixOS/nixpkgs/issues/106093
> +        kernelParams = lib.optionals (!config.boot.zfs.allowHibernation) [ "nohibernate" ];

As also hinted at in https://github.com/NixOS/nixpkgs/pull/171680#issuecomment-1301009811, I've been using ZFS with swap (on a separate partition) with hibernation for a while now and nothing has corrupted :shrug:. I am using a patch on top of Nixpkgs though: https://github.com/infinisil/nixpkgs/commit/448fe5db58cddfcc9258a71ca0c4c11d19ca1ecb. This makes swap restore before ZFS imports.
