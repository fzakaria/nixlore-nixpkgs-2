From: "n0emis" <n0emis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ixp-manager: init at 6.3.1
Date: Tue, 26 Sep 2023 11:37:08 +0000
Message-ID: <241952.rc1337070192@nixpkgs.nixlore.dev>
In-Reply-To: <241952.rc1337063816@nixpkgs.nixlore.dev>
References: <241952@nixpkgs.nixlore.dev> <241952.rc1337063816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241952#discussion_r1337070192
X-GitHub-Login: n0emis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ixp-manager.nix b/nixos/modules/services/web-apps/ixp-manager.nix
> @@ -0,0 +1,521 @@
> [...]
> +        "listen.owner" = config.services.nginx.user;
> +        "listen.group" = config.services.nginx.group;
> +      } // cfg.poolConfig;
> +    };
> +
> +    services.mysql = mkIf cfg.createDatabaseLocally {
> +      enable = true;
> +      package = pkgs.mysql80;

there is unfortunately no other way. ixp-manager only works with mysql 8...
