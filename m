From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Thu, 01 Feb 2024 14:51:59 +0000
Message-ID: <247118.rc1474608351@nixpkgs.nixlore.dev>
In-Reply-To: <247118@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1474608351
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird-server.nix b/nixos/modules/services/networking/netbird-server.nix
> @@ -0,0 +1,529 @@
> [...]
> +      networking.firewall = {
> +        allowedUDPPorts = with settings; [ TURN_PORT (TURN_PORT + 1) 5349 5350 ];
> +        allowedTCPPorts = with settings; [ TURN_PORT (TURN_PORT + 1) ];
> +        allowedUDPPortRanges = [{ from = settings.TURN_MIN_PORT; to = settings.TURN_MAX_PORT; }];
> +      };
> +    })
> +
> +    (mkIf (cfg.enableNginx && cfg.enableCoturn) {

There should be an additional option like `enableACME` to handle this. If used with a different reverse proxy this will not work
