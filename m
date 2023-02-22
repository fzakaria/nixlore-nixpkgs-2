From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: add support for reload
Date: Wed, 22 Feb 2023 08:55:28 +0000
Message-ID: <217536.rc1114014737@nixpkgs.nixlore.dev>
In-Reply-To: <217536.patch.27b7132e811a@nixpkgs.nixlore.dev>
References: <217536@nixpkgs.nixlore.dev> <217536.patch.27b7132e811a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217536#discussion_r1114014737
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -41,6 +41,12 @@ let
> [...]
>        "${if pkgs.stdenv.buildPlatform == pkgs.stdenv.hostPlatform then Caddyfile-formatted else Caddyfile}/Caddyfile";
>  
> +  etcConfigFile = "caddy/Caddyfile";
> +
> +  configPath = if cfg.enableReload
> +    then "/etc/${etcConfigFile}"
> +    else configFile;
> +

I just want to mention it might lead to confusion using `enableReload` with something that is not a Caddyfile such as json, using `configFile` and `adapter`, especially considering that changing the `adapter` will trigger a restart (as changing the adapter alters the systemd commands).

But honestly, that's alright.
Really just wanted to mention it for the record :)
