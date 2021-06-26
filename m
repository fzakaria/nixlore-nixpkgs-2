From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: init
Date: Sat, 26 Jun 2021 18:00:22 +0000
Message-ID: <128189.rc659205836@nixpkgs.nixlore.dev>
In-Reply-To: <128189.patch.1002ce25a07e@nixpkgs.nixlore.dev>
References: <128189@nixpkgs.nixlore.dev> <128189.patch.1002ce25a07e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128189#discussion_r659205836
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nats.nix b/nixos/modules/services/networking/nats.nix
> @@ -0,0 +1,174 @@
> [...]
> +  config = mkIf cfg.enable {
> +    services.nats.settings = {
> +      server_name = mkDefault cfg.serverName;
> +      host = mkDefault cfg.host;
> +      port = mkDefault cfg.port;
> +      jetstream =
> +        optionalAttrs cfg.jetstream { store_dir = mkDefault cfg.dataDir; };
> +    };

I would suggest **not** using `mkDefault` here. All of these values are set by the sysadmins already, so if they want to override they should probably be explicit about it and use `lib.mkForce` in their configuration.
