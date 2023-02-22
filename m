From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: add support for reload
Date: Wed, 22 Feb 2023 15:37:54 +0000
Message-ID: <217536.rc1114521832@nixpkgs.nixlore.dev>
In-Reply-To: <217536.rc1114133287@nixpkgs.nixlore.dev>
References: <217536@nixpkgs.nixlore.dev> <217536.rc1114133287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217536#discussion_r1114521832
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

It doesn’t work indeed, because caddy tries to load the config file in caddyfile format. I’m not sure how I can fix this though. I thought I could do `etcConfigFile = "caddy/${baseNameOf cfg.configFile}";` but this fails (and it would contain the config file hash anyway).

Here are the solutions I could think of:

A. Use a different name for the file in /etc/, eg. `/etc/caddy/caddy_config`. This means we should add a note in the `enableReload` option to mention users will need to set `adapter = "caddyfile"` if they’re using this option and wish to use the caddyfile syntax.
B. Have a dynamic default on `adapter`: `null` when `enableReload = false`, `"caddyfile"` when `enableReload = true`. Not sure it’s doable and/or clean.
C. Change the default value of `adapter` to `"caddyfile"`, and change the file name of `configFile` to something else than `Caddyfile` so we never use caddy’s automatic adapter mechanism.

Option C is very backwards incompatible, option B is probably not feasible, so that leaves only option A, unless you have another idea?
