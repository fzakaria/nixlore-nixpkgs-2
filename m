From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/docker: add daemon.settings option
Date: Wed, 13 Oct 2021 21:14:07 +0000
Message-ID: <141549.rc728452305@nixpkgs.nixlore.dev>
In-Reply-To: <141549.rc728446488@nixpkgs.nixlore.dev>
References: <141549@nixpkgs.nixlore.dev> <141549.rc728446488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141549#discussion_r728452305
X-GitHub-Login: bobvanderlinden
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

> No need to quote for the `-`s.

Oh right, forgot about that. Thanks. They're removed.

> Maybe deprecate with `mkRenamedOptionModule` after the release branch-off?

That sounds like the safest path to take :+1:

~I now used `mkDefault` for all settings, instead of just the few you suggested.~
