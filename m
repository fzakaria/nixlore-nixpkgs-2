From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gitea: update service configuration
Date: Fri, 31 Jul 2020 16:23:29 +0000
Message-ID: <94291.rc463707361@nixpkgs.nixlore.dev>
In-Reply-To: <94291.rc463554982@nixpkgs.nixlore.dev>
References: <94291@nixpkgs.nixlore.dev> <94291.rc463554982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94291#discussion_r463707361
X-GitHub-Login: flokli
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

While there shouldn't really be much of a reason to write PID files at all, gitea should really not use `/var/run`, but `/run`:https://refspecs.linuxfoundation.org/FHS_3.0/fhs/ch05s13.html

I opened https://github.com/go-gitea/gitea/pull/12391, and propose we don't set this here at all.
