From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Tue, 13 Feb 2024 02:39:20 +0000
Message-ID: <247118.rc1487079922@nixpkgs.nixlore.dev>
In-Reply-To: <247118.rc1474608351@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev> <247118.rc1474608351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1487079922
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

Yes and no. There should be a nginx config to host the dashboard.
Independent of this there could be a config to also reverse proxy the other two services incl acme.
This way, I could have nginx as plain webserver but still use a different reverse proxy
