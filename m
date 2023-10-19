From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] lanraragi: init at 0.8.90
Date: Thu, 19 Oct 2023 16:00:36 +0000
Message-ID: <255715.rc1365790496@nixpkgs.nixlore.dev>
In-Reply-To: <255715.rc1365670971@nixpkgs.nixlore.dev>
References: <255715@nixpkgs.nixlore.dev> <255715.rc1365670971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255715#discussion_r1365790496
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lanraragi.nix b/nixos/modules/services/web-apps/lanraragi.nix
> @@ -0,0 +1,97 @@
> [...]
> +    };
> +
> +    users.groups.lanraragi = lib.mkIf (cfg.group == "lanraragi") { };
> +
> +    services.redis.servers.lanraragi = {
> +      enable = true;
> +      port = cfg.redis.port;
> +    };

IIRC it defaults to Redis as its backend (using both for database and job queue, via [Minion](https://github.com/NixOS/nixpkgs/blob/b5f8ec6be261dfc44c3b56b220e2793d1b61512b/pkgs/top-level/perl-packages.nix#L15190-L15204) - the standard LANRaragi Docker image does this.
