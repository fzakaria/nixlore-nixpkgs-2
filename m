From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: introduce option to control hibernation
Date: Wed, 22 Nov 2023 11:05:10 +0000
Message-ID: <171680.rc1401880511@nixpkgs.nixlore.dev>
In-Reply-To: <171680.rc1012119837@nixpkgs.nixlore.dev>
References: <171680@nixpkgs.nixlore.dev> <171680.rc1012119837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171680#discussion_r1401880511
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

> I don't think this is the right workaround. Because it allows people to assign a `swapDevices` but that not taking any effect. I think it would be better to have an assertion like this:
> 
> ```nix
> {
>   assertions = [{
>     assertion = (config.boot.zfs.enable && config.swapDevices != []) -> config.config.boot.zfs.allowHibernation;
>     message = "Using swap with ZFS can corrupt data. Either disable swap by removing all `swapDevices` entries, or if you know what you're doing, ignore this assertion by enabling `boot.zfs.allowHibernation`";
>   }];
> ```

I just got bit by this. I'm only using ZFS on a block file in an EXT4 filesystem so I'm not concerned with hibernating ZFS filesystems. I think this suggestion would aid discoverability.
