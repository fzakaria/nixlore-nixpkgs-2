From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gitea: update service configuration
Date: Fri, 31 Jul 2020 16:30:13 +0000
Message-ID: <94291.rc463710680@nixpkgs.nixlore.dev>
In-Reply-To: <94291.rc463554982@nixpkgs.nixlore.dev>
References: <94291@nixpkgs.nixlore.dev> <94291.rc463554982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94291#discussion_r463710680
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -446,8 +446,10 @@ in
>          Type = "simple";
>          User = cfg.user;
>          Group = "gitea";
> +        RuntimeDirectory = "gitea";
> +        RuntimeDirectoryMode = "0755";
>          WorkingDirectory = cfg.stateDir;
> -        ExecStart = "${gitea}/bin/gitea web";
> +        ExecStart = "${gitea}/bin/gitea web --pid /run/gitea/gitea.pid";

By default, systemd creates a folder in / run. Need to move pifd file to /run/gitea/gitea.pid ?
