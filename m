From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: init
Date: Sat, 26 Jun 2021 17:53:58 +0000
Message-ID: <128189.rc659204777@nixpkgs.nixlore.dev>
In-Reply-To: <128189.patch.1002ce25a07e@nixpkgs.nixlore.dev>
References: <128189@nixpkgs.nixlore.dev> <128189.patch.1002ce25a07e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128189#discussion_r659204777
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nats.nix b/nixos/modules/services/networking/nats.nix
> @@ -0,0 +1,174 @@
> [...]
> +      server_name = mkDefault cfg.serverName;
> +      host = mkDefault cfg.host;
> +      port = mkDefault cfg.port;
> +      jetstream =
> +        optionalAttrs cfg.jetstream { store_dir = mkDefault cfg.dataDir; };
> +    };
> +
> +    systemd.services.nats = {

Can/should we use the [upstream unit](https://github.com/nats-io/nats-server/blob/a8346465e57c1a7f71caff981373d80871f0c890/util/nats-server.service) as a basis for this service? It is fairly simple so may not be worth it... but I thought I'd at least mention the idea.
