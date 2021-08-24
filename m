From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postfixadmin: init at 3.3.10
Date: Tue, 24 Aug 2021 21:37:59 +0000
Message-ID: <135463.rc695235106@nixpkgs.nixlore.dev>
In-Reply-To: <135463.rc694351633@nixpkgs.nixlore.dev>
References: <135463@nixpkgs.nixlore.dev> <135463.rc694351633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135463#discussion_r695235106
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

Just realized that this wouldn't work since the DynamicUser only exists when the service itself is running, but it has to be started *after* the database initialization is finished which is done in a different service, so this is the correct solution here.

Going to resolve the merge conflict locally and merge then.
