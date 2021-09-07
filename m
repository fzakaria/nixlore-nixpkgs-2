From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/owncast: init at 0.0.8
Date: Tue, 07 Sep 2021 22:42:38 +0000
Message-ID: <136233.rc703901335@nixpkgs.nixlore.dev>
In-Reply-To: <136233.patch.1f934dad304e@nixpkgs.nixlore.dev>
References: <136233@nixpkgs.nixlore.dev> <136233.patch.1f934dad304e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136233#discussion_r703901335
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/owncast.nix b/nixos/modules/services/misc/owncast.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +    users = mkIf (cfg.user == "owncast") {
> +      groups."${cfg.group}" = { };
> +      users.owncast = {
> +        isSystemUser = true;
> +        group = "${cfg.group}";
> +        home = "${cfg.dataDir}";
> +        createHome = true;

Maybe you can use `serviceConfig.StateDirectory` instead because using `createHome` in this context [isn't a good idea](https://github.com/NixOS/nixpkgs/pull/115332#issuecomment-792287827).
