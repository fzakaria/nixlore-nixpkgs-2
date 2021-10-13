From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/docker: add daemon.settings option
Date: Wed, 13 Oct 2021 21:04:50 +0000
Message-ID: <141549.rc728446488@nixpkgs.nixlore.dev>
In-Reply-To: <141549.patch.f085d82ce059@nixpkgs.nixlore.dev>
References: <141549@nixpkgs.nixlore.dev> <141549.patch.f085d82ce059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141549#discussion_r728446488
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -219,6 +229,19 @@ in
> [...]
>          }];
> +
> +      virtualisation.docker.daemon.settings = {
> +        group = "docker";
> +        hosts = [ "fd://" ];
> +        "log-driver" = cfg.logDriver;
> +        "storage-driver" = mkIf (cfg.storageDriver != null) cfg.storageDriver;
> +        "live-restore" = cfg.liveRestore;

No need to quote for the `-`s.

I think eventually these should be moved, as in `mkRenamedOptionModule`. I just don't know what's the best way to do it. Last time I suggested immediate deprecation, that wasn't optimal. So perhaps a better idea is to make these default values before going for a proper deprecation.
Maybe deprecate with `mkRenamedOptionModule` after the release branch-off?
```suggestion
        "log-driver" = mkDefault cfg.logDriver;
        "storage-driver" = mkIf (cfg.storageDriver != null) (mkDefault cfg.storageDriver);
        "live-restore" = mkDefault cfg.liveRestore;
```
