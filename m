From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/docker: add daemon.settings option
Date: Wed, 13 Oct 2021 21:12:42 +0000
Message-ID: <141549.rc728451454@nixpkgs.nixlore.dev>
In-Reply-To: <141549.rc728446488@nixpkgs.nixlore.dev>
References: <141549@nixpkgs.nixlore.dev> <141549.rc728446488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141549#discussion_r728451454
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

The goal is to avoid the situation where warnings can't be resolved in out-of-tree projects that want to support all supported releases.
