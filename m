From: "jdbaldry" <jdbaldry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Tue, 22 Nov 2022 02:58:15 +0000
Message-ID: <201562.rc1028779768@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1028273601@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1028273601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1028779768
X-GitHub-Login: jdbaldry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery.nix b/nixos/modules/services/monitoring/osquery.nix
> @@ -0,0 +1,77 @@
> [...]
> +      '';
> +      example = {
> +        options.utc = false;
> +      };
> +      type = types.attrs;
> +    };
> +
> +    flagfile = mkOption {

Came across [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) which is exactly what we need I think. I added options for `database_path`, `logger_path`, and `pidfile` as a demonstration in 49d74a5.
