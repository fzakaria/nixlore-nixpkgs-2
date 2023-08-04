From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Fri, 04 Aug 2023 18:34:03 +0000
Message-ID: <247118.rc1284731053@nixpkgs.nixlore.dev>
In-Reply-To: <247118.rc1284679577@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev> <247118.rc1284679577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1284731053
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird-server.nix b/nixos/modules/services/networking/netbird-server.nix
> @@ -0,0 +1,336 @@
> [...]
> +          root = "${stateDir}/web-ui/";
> +          tryFiles = "$uri /index.html";
> +        };
> +
> +        locations."/signalexchange.SignalExchange/".extraConfig = ''
> +          grpc_pass grpc://localhost:${builtins.toString cfg.ports.signal};
> +          # grpc_ssl_verify off;
> +          grpc_read_timeout 1d;

Same as above ( https://github.com/netbirdio/netbird/blob/main/infrastructure_files/nginx.tmpl.conf )
