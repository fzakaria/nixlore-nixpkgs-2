From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gitea: update service configuration
Date: Sun, 02 Aug 2020 06:40:01 +0000
Message-ID: <94291.rc464039360@nixpkgs.nixlore.dev>
In-Reply-To: <94291.rc463554982@nixpkgs.nixlore.dev>
References: <94291@nixpkgs.nixlore.dev> <94291.rc463554982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94291#discussion_r464039360
X-GitHub-Login: Mic92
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

Should we really block on upstream here? Writing a pid file to `/run/gitea` does not look like it would break anything. Also why was this pid file added now, did it not work before?
