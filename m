From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gitea: update service configuration
Date: Fri, 31 Jul 2020 11:24:06 +0000
Message-ID: <94291.rc463554982@nixpkgs.nixlore.dev>
In-Reply-To: <94291.patch.31ce2636a421@nixpkgs.nixlore.dev>
References: <94291@nixpkgs.nixlore.dev> <94291.patch.31ce2636a421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94291#discussion_r463554982
X-GitHub-Login: aanderse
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

@kolaente out of curiosity what impact will this have? I'm assuming it would have been better to have this all along?
