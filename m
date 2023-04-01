From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: add support for reload
Date: Sat, 01 Apr 2023 04:19:45 +0000
Message-ID: <217536.rc1155054017@nixpkgs.nixlore.dev>
In-Reply-To: <217536.patch.27b7132e811a@nixpkgs.nixlore.dev>
References: <217536@nixpkgs.nixlore.dev> <217536.patch.27b7132e811a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217536#discussion_r1155054017
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -276,6 +304,9 @@ in
>        { assertion = cfg.configFile == configFile -> cfg.adapter == "caddyfile" || cfg.adapter == null;
>          message = "To specify an adapter other than 'caddyfile' please provide your own configuration via `services.caddy.configFile`";
>        }
> +      { assertion = cfg.enableReload -> !adminDisabled;
> +        message = "You need to remove `admin off` from your Caddy configuration in order to use `services.caddy.enableReload`";

Since users can set `services.caddy.configFile = /path/to/config.json`, "remove `admin off`" is not general enough.
