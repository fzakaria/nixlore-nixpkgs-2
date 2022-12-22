From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networking.defaultGateway: add new option for preferred source address
Date: Thu, 22 Dec 2022 17:08:44 +0000
Message-ID: <168796.rc1055671918@nixpkgs.nixlore.dev>
In-Reply-To: <168796.patch.5069e8b4297c@nixpkgs.nixlore.dev>
References: <168796@nixpkgs.nixlore.dev> <168796.patch.5069e8b4297c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168796#discussion_r1055671918
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -140,21 +140,27 @@ let
> [...]
>                    ${optionalString (cfg.defaultGateway6.interface != null) ''
>                      ip -6 route replace ${cfg.defaultGateway6.address} dev ${cfg.defaultGateway6.interface} ${optionalString (cfg.defaultGateway6.metric != null)
>                        "metric ${toString cfg.defaultGateway6.metric}"
>                      } proto static
>                    ''}
> -                  ip -6 route replace default ${optionalString (cfg.defaultGateway6.metric != null)
> +                  ${optionalString (cfg.defaultGateway6.srcAddress != null)
> +                    "sleep 2s && "}ip -6 route replace default ${optionalString (cfg.defaultGateway6.metric != null)

I don't really like the sleep thing
