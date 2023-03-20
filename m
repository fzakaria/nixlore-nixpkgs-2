From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: add support for reload
Date: Mon, 20 Mar 2023 13:09:17 +0000
Message-ID: <217536.rc1142088815@nixpkgs.nixlore.dev>
In-Reply-To: <217536.rc1136776641@nixpkgs.nixlore.dev>
References: <217536@nixpkgs.nixlore.dev> <217536.rc1136776641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217536#discussion_r1142088815
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -267,6 +276,22 @@ in
> [...]
> +    enableReload = mkOption {
> +      default = true;
> +      type = types.bool;
> +      description = lib.mdDoc ''
> +        Reload Caddy when configuration file changes (instead of restart).
> +        The configuration file is exposed at {file}`/etc/${etcConfigFile}`.
> +
> +        Note that enabling this option requires the [admin API](https://caddyserver.com/docs/caddyfile/options#admin)

I’ve added an assertion for that. Reading the whole adapted config with `readFile` and `fromJSON` resulted in an error saying I can’t use a file that contains other derivations paths, so I used `jq` to only extract the interesting part. Let me know if there’s a better way to do it.
