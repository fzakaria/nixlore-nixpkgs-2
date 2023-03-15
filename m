From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: add support for reload
Date: Wed, 15 Mar 2023 09:37:27 +0000
Message-ID: <217536.rc1136774784@nixpkgs.nixlore.dev>
In-Reply-To: <217536.r1341007453@nixpkgs.nixlore.dev>
References: <217536@nixpkgs.nixlore.dev> <217536.r1341007453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217536#discussion_r1136774784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -132,6 +132,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>    [upstream's release notes](https://github.com/iputils/iputils/releases/tag/20221126)
>    for more details and available replacements.
>  
> +- The new option `services.caddy.enableReload` is enabled by default, and allows reloading the Caddy service instead of restarting it if a config file is the only thing that changes. This option must be disabled if you have turned off the [Caddy admin API](https://caddyserver.com/docs/caddyfile/options#admin). If you keep this option enabled, you should consider setting [`grace_period`](https://caddyserver.com/docs/caddyfile/options#grace-period) to a non-infinite value to prevent Caddy from delaying the reload indefinitely.

```suggestion
- The Caddy module gained a new options named `services.caddy.enableReload` which is enabled by default and allows reloading the service instead of restarting if only a config file changed. This option must be disabled if you have turned off the [Caddy admin API](https://caddyserver.com/docs/caddyfile/options#admin). If you keep this option enabled, you should consider setting [`grace_period`](https://caddyserver.com/docs/caddyfile/options#grace-period) to a non-infinite value to prevent Caddy from delaying the reload indefinitely.
```
If this is enabled by default, we should set a grace_period, too
