From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wstunnel: init
Date: Mon, 03 Apr 2023 22:34:01 +0000
Message-ID: <218545.rc1156513070@nixpkgs.nixlore.dev>
In-Reply-To: <218545.rc1155379100@nixpkgs.nixlore.dev>
References: <218545@nixpkgs.nixlore.dev> <218545.rc1155379100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218545#discussion_r1156513070
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -0,0 +1,369 @@
> [...]
> +        description = mdDoc "Port to listen on. Setting this to a value below 1024 will also give the process the required `CAP_NET_BIND_SERVICE` capability.";
> +        type = types.port;
> +        default = if config.enableHTTPS then 443 else 80;
> +        defaultText = literalExpression "if enableHTTPS then 443 else 80";
> +      };
> +
> +      restrictTo = mkOption {
> +        description = mdDoc "Accepted traffic will be forwarded only to this service. Set to `null` to disable this option.";

My reasoning here was to force the user to think about whether they *really* want to let the wstunnel instance forward connections to arbitrary servers, because they might be implicitly relying on the protocol layer above wstunnel (for instance a wireguard vpn being tunneled through wstunnel) to take care of the authentication.
