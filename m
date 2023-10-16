From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 16 Oct 2023 08:34:08 +0000
Message-ID: <244941.rc1360313265@nixpkgs.nixlore.dev>
In-Reply-To: <244941.rc1359832955@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.rc1359832955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1360313265
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1003,7 +202,7 @@ in
>        type = with types; nullOr path;
>        default = null;
>        example = "/var/lib/hedgedoc/hedgedoc.env";
> -      description = lib.mdDoc ''
> +      description = mdDoc ''
>          Environment file as defined in {manpage}`systemd.exec(5)`.
>  
>          Secrets may be passed to the service without adding them to the world-readable

I'm not entirely sure what you mean. `LoadCredential` and `EnvironmentFile` are two very different things, so "migrating" from one to the other doesn't really make sense to me.

How would you go about letting hedgedoc know about the files in `$CREDENTIALS_DIRECTORY`? Loop over them and export them into the environment? Or create a copy of the config file in `RuntimeDirectory` and use some kind of tactic similar to `envsubst` just with files instead?
