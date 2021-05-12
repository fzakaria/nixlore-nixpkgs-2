From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: support user and group options
Date: Wed, 12 May 2021 02:16:39 +0000
Message-ID: <122647.rc630675922@nixpkgs.nixlore.dev>
In-Reply-To: <122647.patch.fff9cf00fd1c@nixpkgs.nixlore.dev>
References: <122647@nixpkgs.nixlore.dev> <122647.patch.fff9cf00fd1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122647#discussion_r630675922
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy.nix b/nixos/modules/services/web-servers/caddy.nix
> @@ -142,13 +154,13 @@ in {
> [...]
> +      group = cfg.group;
> +      uid = config.ids.uids.${cfg.user};
>        home = cfg.dataDir;
>        createHome = true;
>      };
>  
> -    users.groups.caddy.gid = config.ids.uids.caddy;
> +    users.groups.${cfg.group}.gid = config.ids.uids.${cfg.user};

This doesn't make sense and can result in build errors.
