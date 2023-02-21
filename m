From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: add support for reload
Date: Tue, 21 Feb 2023 19:33:05 +0000
Message-ID: <217536.rc1113489420@nixpkgs.nixlore.dev>
In-Reply-To: <217536.patch.27b7132e811a@nixpkgs.nixlore.dev>
References: <217536@nixpkgs.nixlore.dev> <217536.patch.27b7132e811a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217536#discussion_r1113489420
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -267,6 +271,15 @@ in
> [...]
>  
> +    enableReload = mkOption {
> +      default = false;
> +      type = types.bool;
> +      description = lib.mdDoc ''
> +        Reload Caddy when configuration file changes (instead of restart).
> +        The configuration file is exposed at {file}`/etc/caddy/Caddyfile`.
> +        See also `systemd.services.*.restartIfChanged`.

Why this is added?  Should it be reloadTriggers?
