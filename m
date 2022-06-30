From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phylactery: init at 0.1.1
Date: Thu, 30 Jun 2022 08:24:28 +0000
Message-ID: <179425.rc910748172@nixpkgs.nixlore.dev>
In-Reply-To: <179425.rc909677711@nixpkgs.nixlore.dev>
References: <179425@nixpkgs.nixlore.dev> <179425.rc909677711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179425#discussion_r910748172
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/phylactery.nix b/nixos/modules/services/web-apps/phylactery.nix
> @@ -0,0 +1,51 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.phylactery = {
> +      environment = {
> +        PHYLACTERY_ADDRESS = "${cfg.host}:${toString cfg.port}";
> +        PHYLACTERY_LIBRARY = cfg.library;

Explicit is better than implicit I guess :shrug:
