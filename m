From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: introduce option to control hibernation
Date: Mon, 27 Nov 2023 23:23:28 +0000
Message-ID: <171680.rc1406889011@nixpkgs.nixlore.dev>
In-Reply-To: <171680.rc1012119837@nixpkgs.nixlore.dev>
References: <171680@nixpkgs.nixlore.dev> <171680.rc1012119837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171680#discussion_r1406889011
X-GitHub-Login: ElvishJerricco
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

@infinisil that patch *helps*. Certainly, it *should* be quite rare with that patch. But "quite a rare, but known, source of data loss" is not something we want people using by accident.

@RyanGibb That assertion doesn't really *do* anything though? `allowHibernation` *implies* that `nohibernate` is not in the cmdline. Unless the user manually added it themselves *and* enabled `allowHibernation`. While that would be a nonsensical thing for them to do, it would at least be safe, and nothing to worry about, and means that they explicitly added both configuration lines.
