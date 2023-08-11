From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Fri, 11 Aug 2023 12:14:07 +0000
Message-ID: <247118.rc1291267926@nixpkgs.nixlore.dev>
In-Reply-To: <247118.r1573546882@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev> <247118.r1573546882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1291267926
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird-server.nix b/nixos/modules/services/networking/netbird-server.nix
> @@ -0,0 +1,423 @@
> [...]
> +          Scope = builtins.concatStringsSep " " NETBIRD_AUTH_SUPPORTED_SCOPES;
> +          RedirectURLs = NETBIRD_AUTH_PKCE_REDIRECT_URLS;
> +          UseIDToken = NETBIRD_AUTH_PKCE_USE_ID_TOKEN;
> +        };
> +      };
> +    };
> +
> +    services.nginx.virtualHosts = {

Can you guard this behind a new enable option? Some users might prefer to use a different reverse proxy (or proxy via another machine) so adding this unconditionally is probably not desirable.
