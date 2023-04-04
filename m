From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixelfed: init at 0.11.5, module, tests
Date: Tue, 04 Apr 2023 14:22:33 +0000
Message-ID: <207194.rc1157335691@nixpkgs.nixlore.dev>
In-Reply-To: <207194.rc1148685423@nixpkgs.nixlore.dev>
References: <207194@nixpkgs.nixlore.dev> <207194.rc1148685423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207194#discussion_r1157335691
X-GitHub-Login: RaitoBezarius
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

What's the benefit?
