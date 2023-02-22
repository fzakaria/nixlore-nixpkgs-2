From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: add support for reload
Date: Wed, 22 Feb 2023 16:06:59 +0000
Message-ID: <217536.rc1114564412@nixpkgs.nixlore.dev>
In-Reply-To: <217536.rc1113498080@nixpkgs.nixlore.dev>
References: <217536@nixpkgs.nixlore.dev> <217536.rc1113498080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217536#discussion_r1114564412
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -267,6 +271,15 @@ in
>        '';
>      };
>  
> +    enableReload = mkOption {
> +      default = false;

I just tested it and yes, there’s the usual systemd error:

```
reloading the following units: caddy.service
Job for caddy.service failed.
See "systemctl status caddy.service" and "journalctl -xeu caddy.service" for details.
warning: error(s) occurred while switching to the new configuration
```

Note the API is enabled by default so you have to disable it explicitly for this to fail. In the current version of this module this is already a "problem" since it makes `systemctl reload caddy` unusable. I’m not sure if we should do something about it (except maybe mentioning it in the `enableReload` docs).
