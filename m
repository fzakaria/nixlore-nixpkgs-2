From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Sat, 05 Aug 2023 16:02:43 +0000
Message-ID: <247118.rc1285080235@nixpkgs.nixlore.dev>
In-Reply-To: <247118.rc1285049595@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev> <247118.rc1285049595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1285080235
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird-server.nix b/nixos/modules/services/networking/netbird-server.nix
> @@ -0,0 +1,343 @@
> [...]
> +    };
> +
> +    networking.firewall.allowedTCPPorts = [ 80 443 33073 10000 ];
> +
> +    services.nginx.virtualHosts = {
> +      ${cfg.settings.NETBIRD_DOMAIN} = {
> +        forceSSL = true;
> +        enableACME = true;

Actually, it is only needed when you configure things with docker (see https://github.com/netbirdio/netbird/blob/main/infrastructure_files/configure.sh#L114 ), it is enough to pass no certificate or key file to the management config for it to work in our case
