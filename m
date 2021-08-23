From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postfixadmin: init at 3.3.10
Date: Mon, 23 Aug 2021 22:30:29 +0000
Message-ID: <135463.rc694351633@nixpkgs.nixlore.dev>
In-Reply-To: <135463.patch.749caaef5bd6@nixpkgs.nixlore.dev>
References: <135463@nixpkgs.nixlore.dev> <135463.patch.749caaef5bd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135463#discussion_r694351633
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfixadmin.nix b/nixos/modules/services/mail/postfixadmin.nix
> @@ -0,0 +1,198 @@
> [...]
> +
> +with lib;
> +
> +let
> +  cfg = config.services.postfixadmin;
> +  fpm = config.services.phpfpm.pools.postfixadmin;
> +  localDB = cfg.database.host == "localhost";
> +  user = if localDB then cfg.database.username else "nginx";

I think that the naming `database.username` is slightly misleading here. Apart from that, what's wrong with using `DynamicUser` in conjunction with `StateDirectory` (it's getting late, so perhaps I'm missing something :))?
