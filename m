From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wstunnel: init
Date: Mon, 03 Apr 2023 23:28:29 +0000
Message-ID: <218545.rc1156543850@nixpkgs.nixlore.dev>
In-Reply-To: <218545.rc1155379100@nixpkgs.nixlore.dev>
References: <218545@nixpkgs.nixlore.dev> <218545.rc1155379100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218545#discussion_r1156543850
X-GitHub-Login: pennae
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

if the other options by and large are named after wstunnel args then yes. hadn't checked that. :)
