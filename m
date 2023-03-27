From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixelfed: init at 0.11.5, module, tests
Date: Mon, 27 Mar 2023 00:36:47 +0000
Message-ID: <207194.rc1148685423@nixpkgs.nixlore.dev>
In-Reply-To: <207194.patch.51c5aae874bb@nixpkgs.nixlore.dev>
References: <207194@nixpkgs.nixlore.dev> <207194.patch.51c5aae874bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207194#discussion_r1148685423
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
> @@ -0,0 +1,472 @@
> [...]
> +    users.users.pixelfed = mkIf (cfg.user == "pixelfed") {
> +      isSystemUser = true;
> +      group = cfg.group;
> +      extraGroups = lib.optional cfg.redis.createLocally "redis-pixelfed";
> +    };
> +    users.groups.pixelfed = mkIf (cfg.group == "pixelfed") { };
> +
> +    services.redis.servers.pixelfed.enable = cfg.redis.createLocally;

This should be in an mkIf
