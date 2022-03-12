From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sat, 12 Mar 2022 12:56:44 +0000
Message-ID: <162624.rc825298781@nixpkgs.nixlore.dev>
In-Reply-To: <162624.rc825297281@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev> <162624.rc825297281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r825298781
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -0,0 +1,227 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    services.redis.servers.netbox.enable = true;
> +
> +    services.postgresql = {
> +      enable = true;

This wouldn't be the first time we do it. I think the same comment you made about `redis` assumptions applies here.

This PR is the first time someone can run a NixOS provided version of this software so I think we can leave the hard coded database configuration as is. In the future I would assume someone will add a set of `database` options, including `database.createLocally` (a common pattern in NoxOS modules), so this can be made configurable. **Eventually** someone will file an issue requesting this feature, but not today.

Normally I would offer to help and could add the options for you, but I'm a bit overloaded at the moment.
