From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale-nginx-auth: init at 1.48.2
Date: Thu, 19 Oct 2023 18:10:32 +0000
Message-ID: <255023.rc1365934105@nixpkgs.nixlore.dev>
In-Reply-To: <255023.rc1365494521@nixpkgs.nixlore.dev>
References: <255023@nixpkgs.nixlore.dev> <255023.rc1365494521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255023#discussion_r1365934105
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/tailscale-auth.nix b/nixos/modules/services/web-servers/nginx/tailscale-auth.nix
> @@ -0,0 +1,166 @@
> [...]
> +        User = cfg.user;
> +        Group = cfg.group;
> +
> +
> +        BindReadOnlyPaths = [
> +          "/nix/store"
> +        ];
> +        BindPaths = [ "/run/tailscale/tailscaled.sock" ];

Done (didn't use `->` as the assertion only gets evaluated if cfg.enable is true)
