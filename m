From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: add exportOnShutdown option, set in installer
Date: Thu, 19 Nov 2026 14:33:42 +0000
Message-ID: <590221.rc4630201064@nixpkgs.nixlore.dev>
In-Reply-To: <590221.patch.ad52766345d7@nixpkgs.nixlore.dev>
References: <590221@nixpkgs.nixlore.dev> <590221.patch.ad52766345d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590221#discussion_r4630201064
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119143342.J1qHmO3nuiFGiAnu7EjdwDOMHYd3SZc13wdH6lr_Ix8@z>

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -382,6 +386,16 @@ in
> [...]
>  
> +      exportOnShutdown = lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;
> +        description = ''
> +          Whether to export all imported ZFS pools on shutdown.
> +
> +          See `man zpool-export` for details.

I'm not sure these annotations are actually used for anything, but might as well follow the pattern:
```suggestion
          See {manpage}`zpool-export(1)` for details.
```
