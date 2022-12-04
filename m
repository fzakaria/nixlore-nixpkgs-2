From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zinc: init at version 0.3.5
Date: Sun, 04 Dec 2022 21:44:59 +0000
Message-ID: <202764.rc1039034858@nixpkgs.nixlore.dev>
In-Reply-To: <202764.patch.18fc6612f571@nixpkgs.nixlore.dev>
References: <202764@nixpkgs.nixlore.dev> <202764.patch.18fc6612f571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202764#discussion_r1039034858
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/zinc.nix b/nixos/modules/services/search/zinc.nix
> @@ -0,0 +1,110 @@
> [...]
> +      description = "ZincSearch Daemon";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      environment = {
> +        ZINC_FIRST_ADMIN_USER = cfg.firstAdminUsername;
> +        ZINC_SERVER_PORT = toString cfg.port;
> +        ZINC_PROMETHEUS_ENABLE = "true";
> +        GIN_MODE = "release"; # https://github.com/zinclabs/zinc/blob/16ccff60aa361421e0075e44e47142986cedebe1/pkg/config/config.go#L121

The comment fails to explain why though
