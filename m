From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/node-red: add module
Date: Wed, 28 Jul 2021 13:56:19 +0000
Message-ID: <116578.rc678325958@nixpkgs.nixlore.dev>
In-Reply-To: <116578.rc678241309@nixpkgs.nixlore.dev>
References: <116578@nixpkgs.nixlore.dev> <116578.rc678241309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116578#discussion_r678325958
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/node-red.nix b/nixos/modules/services/web-apps/node-red.nix
> @@ -0,0 +1,151 @@
> [...]
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Open ports in the firewall for the server.
> +      '';
> +    };
> +
> +    withNpmAndGcc = mkOption {

I disagree. This service is only useful with access to the library of 3000+ nodes available from https://flows.nodered.org/search?type=node. I think it's very bad to provide services that are not functional or practical at all. I would only support the addition of Node-RED as a service to nixpkgs with this option remaining present.

e5bc2a3 makes the `withNpmAndGcc` option wrap any `cfg.package` 
4ab3d42 updates the description in line with what you're suggesting, but only as much as necessary.
