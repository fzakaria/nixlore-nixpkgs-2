From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: introduce option to control hibernation
Date: Mon, 27 Nov 2023 22:30:46 +0000
Message-ID: <171680.rc1406841882@nixpkgs.nixlore.dev>
In-Reply-To: <171680.rc1012119837@nixpkgs.nixlore.dev>
References: <171680@nixpkgs.nixlore.dev> <171680.rc1012119837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171680#discussion_r1406841882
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

> infinisil's suggestion would disable swap entirely with ZFS, which is certainly not desirable. We don't really have a way to know at eval-time whether a user intends to use hibernation, so it's difficult to warn about.

Hmm, how about:
```
{
  assertions = [{
    assertion = (config.boot.zfs.enable && ! (builtins.elem "nohibernate" config.boot.kernelParams)) -> config.config.boot.zfs.allowHibernation;
    message = "Using hibernation with ZFS can corrupt data. Either disable hibernation with `boot.kernelParams = [ "nohibernate" ]` or if you know what you're doing, ignore this assertion by enabling `boot.zfs.allowHibernation`";
  }];
```
