From: "elseym" <elseym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Allow customizing config.gateway.json for Unifi
Date: Mon, 28 Dec 2020 12:02:14 +0000
Message-ID: <107296.rc549323316@nixpkgs.nixlore.dev>
In-Reply-To: <107296.patch.6f310e5e369f@nixpkgs.nixlore.dev>
References: <107296@nixpkgs.nixlore.dev> <107296.patch.6f310e5e369f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107296#discussion_r549323316
X-GitHub-Login: elseym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
> @@ -28,10 +28,36 @@ let
> [...]
> +        options = {
> +          configGateway = mkOption {
> +            type = types.either types.str types.attrs;
> +            description = ''
> +              The gateway configuration as per https://help.ui.com/hc/en-us/articles/215458888-UniFi-USG-Advanced-Configuration-Using-config-gateway-json.
> +            '';
> +          };
> +        };

i'd find the following interface a bit clearer:
- an option `gatewayConfig` of type `attrs` that will be rendered as json
- and an option `gatewayConfigFile` of type `nullOr path`, taking precedence over `gatewayConfig` if set

what do you think?
