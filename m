From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale-nginx-auth: init at 1.48.2
Date: Thu, 19 Oct 2023 17:57:35 +0000
Message-ID: <255023.rc1365921556@nixpkgs.nixlore.dev>
In-Reply-To: <255023.rc1365477375@nixpkgs.nixlore.dev>
References: <255023@nixpkgs.nixlore.dev> <255023.rc1365477375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255023#discussion_r1365921556
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/tailscale-auth.nix b/nixos/modules/services/web-servers/nginx/tailscale-auth.nix
> @@ -0,0 +1,166 @@
> [...]
> +            proxy_set_header X-Webauth-Name "$auth_name";
> +            proxy_set_header X-Webauth-Login "$auth_login";
> +            proxy_set_header X-Webauth-Tailnet "$auth_tailnet";
> +            proxy_set_header X-Webauth-Profile-Picture "$auth_profile_picture";
> +
> +            ${lib.optionalString (cfg.expectedTailnet != "") ''proxy_set_header Expected-Tailnet "${cfg.expectedTailnet}";''}
> +          '';
> +      }) cfg.virtualHosts);

Ah right, actually using this often but somehow didn't think of it here. Thanks!
