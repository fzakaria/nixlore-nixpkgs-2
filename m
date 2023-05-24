From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: first-class PROXY protocol support
Date: Wed, 24 May 2023 15:26:56 +0000
Message-ID: <213510.rc1204390065@nixpkgs.nixlore.dev>
In-Reply-To: <213510.rc1204374457@nixpkgs.nixlore.dev>
References: <213510@nixpkgs.nixlore.dev> <213510.rc1204374457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213510#discussion_r1204390065
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -534,13 +552,53 @@ in
> [...]
> +              description = lib.mdDoc "Extra parameters of this listen directive.";
> +              default = null;
> +              example = [ "backlog=1024" "deferred" ];
> +            };
> +          };
> +        });
> +        default = [];
> +        example = literalExpression ''[ { addr = "10.0.0.12"; proxyProtocol = true; ssl = true; } { addr = "0.0.0.0"; } { addr = "[::0]"; } ]'';

good point
