From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: introduce option to control hibernation
Date: Mon, 27 Nov 2023 22:11:34 +0000
Message-ID: <171680.rc1406821430@nixpkgs.nixlore.dev>
In-Reply-To: <171680.rc1012119837@nixpkgs.nixlore.dev>
References: <171680@nixpkgs.nixlore.dev> <171680.rc1012119837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171680#discussion_r1406821430
X-GitHub-Login: RyanGibb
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

> The issue is that you cannot hibernate while ZFS pools are imported, period, no matter where the swap is stored, or else those pools have a chance of being irreparably corrupted.

Makes sense! Though, the discoverability for [hibernation being disabled](https://github.com/NixOS/nixpkgs/blob/d2e4de209881b38392933fabf303cde3454b0b4c/nixos/modules/tasks/filesystems/zfs.nix#L545) is not great. I only realized ZFS was the problem after reading [this](https://discourse.nixos.org/t/hibernate-doesnt-work-anymore/24673/12?u=ryang) discourse post. I'm really not using ZFS in anger, so I'm happy to risk data loss for being able to hibernate my laptop, and I think @infinisil's suggestion would make this clear to new users.
