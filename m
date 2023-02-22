From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: add support for reload
Date: Wed, 22 Feb 2023 22:27:43 +0000
Message-ID: <217536.rc1115037363@nixpkgs.nixlore.dev>
In-Reply-To: <217536.rc1114133287@nixpkgs.nixlore.dev>
References: <217536@nixpkgs.nixlore.dev> <217536.rc1114133287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217536#discussion_r1115037363
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -41,6 +41,12 @@ let
>      in
>        "${if pkgs.stdenv.buildPlatform == pkgs.stdenv.hostPlatform then Caddyfile-formatted else Caddyfile}/Caddyfile";
>  
> +  etcConfigFile = "caddy/Caddyfile";
> +
> +  configPath = if cfg.enableReload
> +    then "/etc/${etcConfigFile}"
> +    else configFile;

Cool, I didn’t know about `defaultText` so I was getting an error saying that the default value of an option can’t depend on another option. It works fine when adding `defaultText`.
