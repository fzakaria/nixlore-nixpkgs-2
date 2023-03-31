From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: add support for reload
Date: Fri, 31 Mar 2023 22:23:03 +0000
Message-ID: <217536.rc1154953051@nixpkgs.nixlore.dev>
In-Reply-To: <217536.rc1136776969@nixpkgs.nixlore.dev>
References: <217536@nixpkgs.nixlore.dev> <217536.rc1136776969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217536#discussion_r1154953051
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -267,6 +276,22 @@ in
> [...]
> +      description = lib.mdDoc ''
> +        Reload Caddy when configuration file changes (instead of restart).
> +        The configuration file is exposed at {file}`/etc/${etcConfigFile}`.
> +
> +        Note that enabling this option requires the [admin API](https://caddyserver.com/docs/caddyfile/options#admin)
> +        to not be turned off.
> +
> +        If you enable this option, consider setting [`grace_period`](https://caddyserver.com/docs/caddyfile/options#grace-period)

> You mean setting `grace_period`?

Maybe we don't. I thought this was a no brainer setting but actually this seems to be a worse implementation of nginx reload feature which does not block new connections.

> It already deviates a quite a bit from upstream.

That is not necessarily bad if the program is more secure or the option should almost always be turned on, which I don't think is the case here.
