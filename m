From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Mon, 24 Oct 2022 14:37:51 +0000
Message-ID: <191768.rc1003396535@nixpkgs.nixlore.dev>
In-Reply-To: <191768.rc1003375298@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.rc1003375298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r1003396535
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -296,76 +204,85 @@ let
> [...]
>        };
>      };
>    };
>  in {
> +  imports = [
> +    (mkRenamedOptionModule [ "services" "grafana" "protocol" ] [ "services" "grafana" "settings" "server" "protocol" ])
> +    (mkRenamedOptionModule [ "services" "grafana" "addr" ] [ "services" "grafana" "settings" "server" "http_addr" ])
> +    (mkRenamedOptionModule [ "services" "grafana" "port" ] [ "services" "grafana" "settings" "server" "http_port" ])

Dang, I also missed that, sorry! (perhaps partly because it's not bold red).
