From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/davical: init
Date: Tue, 10 Aug 2021 12:55:17 +0000
Message-ID: <121406.rc685989294@nixpkgs.nixlore.dev>
In-Reply-To: <121406.patch.9ffafff0d527@nixpkgs.nixlore.dev>
References: <121406@nixpkgs.nixlore.dev> <121406.patch.9ffafff0d527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121406#discussion_r685989294
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/davical.nix b/nixos/modules/services/web-apps/davical.nix
> @@ -0,0 +1,236 @@
> [...]
> +        "php_value[register_globals]" = "0";
> +        "php_value[error_reporting]" = "E_ALL & ~E_NOTICE";
> +        "php_value[default_charset]" = "utf-8";
> +      } // cfg.poolConfig;
> +    };
> +
> +    services.postgresql = {
> +      enable = true;

What if the user wants to connect to a remote database instead? We've had requests like this in the past when modules don't allow that. Personally I recommend a set of `database` options which includes a `createLocally` option. Take a look at the [redmine](https://github.com/NixOS/nixpkgs/blob/nixos-21.05/nixos/modules/services/misc/redmine.nix) application as an example of a set of `database` options, or search `createLocally under https://search.nixos.org/ and take a peak at any of the modules which implement this.
