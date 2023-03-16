From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: add support for reload
Date: Thu, 16 Mar 2023 03:12:13 +0000
Message-ID: <217536.rc1138038793@nixpkgs.nixlore.dev>
In-Reply-To: <217536.rc1136776641@nixpkgs.nixlore.dev>
References: <217536@nixpkgs.nixlore.dev> <217536.rc1136776641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217536#discussion_r1138038793
X-GitHub-Login: emilylange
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

I guess, technically, we could run [`caddy adapt`](https://caddyserver.com/docs/command-line#caddy-adapt) in a `pkgs.runCommand` and check if [`admin.disabled`](https://caddyserver.com/docs/json/admin/) in the resulting json is either unset or set to `false`.

Other than that? No, I don't think so.
