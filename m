From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] WIP: chatwoot
Date: Mon, 26 Apr 2021 09:25:13 +0000
Message-ID: <120566.rc620123715@nixpkgs.nixlore.dev>
In-Reply-To: <120566.rc620122493@nixpkgs.nixlore.dev>
References: <120566@nixpkgs.nixlore.dev> <120566.rc620122493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120566#discussion_r620123715
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/chatwoot.nix b/nixos/modules/services/misc/chatwoot.nix
> @@ -0,0 +1,155 @@
> [...]
> +        enableACME = true;
> +
> +        locations."/" = {
> +          proxyPass = "http://localhost:${toString cfg.port}";
> +          proxyWebsockets = true;
> +        };
> +      };
> +    };

These are adapted from https://github.com/chatwoot/chatwoot/blob/develop/deployment/nginx_chatwoot.conf

It's optional for convenience and can be enabled with services.chatwoot.nginx
