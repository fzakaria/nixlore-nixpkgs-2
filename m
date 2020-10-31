From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: fix overwriting of tls settings in config
Date: Sat, 31 Oct 2020 08:02:47 +0000
Message-ID: <97618.rc515470073@nixpkgs.nixlore.dev>
In-Reply-To: <97618.patch.00d257c7c380@nixpkgs.nixlore.dev>
References: <97618@nixpkgs.nixlore.dev> <97618.patch.00d257c7c380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97618#discussion_r515470073
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy.nix b/nixos/modules/services/web-servers/caddy.nix
> @@ -21,7 +21,7 @@ let
>    '';
>    tlsJSON = pkgs.writeText "tls.json" (builtins.toJSON tlsConfig);
>    configJSON = pkgs.runCommand "caddy-config.json" { } ''
> -    ${pkgs.jq}/bin/jq -s '.[0] * .[1]' ${adaptedConfig} ${tlsJSON} > $out
> +    ${pkgs.jq}/bin/jq -s '.[0] * {"apps": {"tls": {"automation": {"policies": (if .[0].apps.tls.automation.policies == .[1]?.apps.tls.automation.policies then .[0].apps.tls.automation.policies else (.[0].apps.tls.automation.policies + .[1]?.apps.tls.automation.policies) end)}}}}' ${adaptedConfig} ${tlsJSON} > $out

can we put this in a let expression with a comment? (that being the complicated part of the jq expression)
