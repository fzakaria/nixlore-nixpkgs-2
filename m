From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: add support for reload
Date: Tue, 21 Feb 2023 20:47:02 +0000
Message-ID: <217536.rc1113549835@nixpkgs.nixlore.dev>
In-Reply-To: <217536.rc1113498080@nixpkgs.nixlore.dev>
References: <217536@nixpkgs.nixlore.dev> <217536.rc1113498080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217536#discussion_r1113549835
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

[The docs](https://caddyserver.com/docs/command-line#caddy-reload) don’t mention any setting that couldn’t be handled by the reload command. However the reload command needs the admin endpoint to be enabled:

> Because this command uses the API, the admin endpoint must not be disabled.

Since [the admin endpoint can be disabled](https://caddyserver.com/docs/json/admin/) the reload command might not work in all environments. But we could still set the option by default and allow disabling it.
