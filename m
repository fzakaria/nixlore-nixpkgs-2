From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Mon, 12 Feb 2024 22:59:42 +0000
Message-ID: <247118.rc1486896990@nixpkgs.nixlore.dev>
In-Reply-To: <247118.rc1474608351@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev> <247118.rc1474608351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1486896990
X-GitHub-Login: Tom-Hubrecht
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

I mean, the option is named `configureNginx`, as I don't use any other reverse proxy, I don't feel confident maintaining them. The best course of action is to set `configureNginx` to `false` and configure your reverse proxy yourself.
